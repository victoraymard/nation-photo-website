(() => {
  const $ = (s, c = document) => c.querySelector(s), $$ = (s, c = document) => [...c.querySelectorAll(s)];
  const eur = n => new Intl.NumberFormat('fr-FR', { style: 'currency', currency: 'EUR', minimumFractionDigits: n % 1 ? 2 : 0, maximumFractionDigits: 2 }).format(n);
  document.documentElement.classList.add('js');

  // Menu mobile
  const mb = $('.menu-btn'), nav = $('#nav');
  const menu = open => { mb.setAttribute('aria-expanded', open); mb.textContent = open ? 'Fermer' : 'Menu'; nav.classList.toggle('is-open', open); };
  mb.addEventListener('click', () => menu(mb.getAttribute('aria-expanded') !== 'true'));
  $('.site-header').addEventListener('keydown', e => { if (e.key === 'Escape' && nav.classList.contains('is-open')) { menu(false); mb.focus(); } });

  // Négatif / positif
  const rev = $('#rev');
  rev?.addEventListener('input', () => { $('.reveal__frame').style.setProperty('--x', rev.value + '%'); rev.setAttribute('aria-valuetext', rev.value + ' % révélé'); });

  // Tunnel labo
  const form = $('#lab');
  if (form) {
    const rules = JSON.parse($('#rules').textContent), steps = $$('.step', form), tabs = $$('.strip button', form), add = $('#add'), addText = add.textContent;
    let cur = 0, timer;
    const v = n => form.elements[n].value;
    const refresh = announce => {
      const jet = v('format') === 'jetable';
      $$('[name=process]', form).forEach(i => { i.disabled = jet && ['e6', 'ecn2'].includes(i.value); if (i.disabled && i.checked) $('[name=process][value=c41]', form).checked = true; });
      $('#jet-hint').hidden = !jet;
      const e = v('process') === 'e6' ? 2 : 1, images = v('scan') !== 'aucun' || v('prints') !== 'aucun', exp = (e + (images ? e : 0)) * 8;
      const p = rules.process[v('process')], s = rules.scan[v('scan')], t = rules.prints[v('prints')];
      const lines = [['Développement ' + p[0].toLowerCase(), p[2] * 8]];
      if (s[2]) lines.push(['Scan ' + (v('scan') === 'hd' ? 'HD' : s[0].toLowerCase()), s[2] * 8]);
      if (t[2]) lines.push([v('prints') === 'lecture' ? 'Tirages de lecture' : 'Tirages ' + t[0], t[2] * 8]);
      if (v('speed') === 'express') lines.push(['Traitement express', exp]);
      $('#exp-p').textContent = '+ ' + eur(exp);
      const unit = lines.reduce((a, l) => a + l[1], 0), q = Math.min(20, Math.max(1, parseInt(v('qty'), 10) || 1));
      $('#sum').replaceChildren(...lines.map(l => { const d = document.createElement('div'), a = document.createElement('dt'), b = document.createElement('dd'); a.textContent = l[0]; b.textContent = eur(l[1]); d.append(a, b); return d; }));
      $('#sum-q').textContent = q + (q > 1 ? ' films' : ' film'); $('#sum-u').textContent = eur(unit); $('#sum-t').textContent = $('#mt').textContent = eur(unit * q);
      const crop = $('#crop'); crop.hidden = v('scan') === 'aucun'; crop.dataset.q = v('scan');
      if (announce) { clearTimeout(timer); timer = setTimeout(() => { $('#live').textContent = 'Total : ' + eur(unit * q); }, 500); }
    };
    const show = (i, focus = true, push = true) => {
      cur = Math.max(0, Math.min(3, i)); steps.forEach((s, n) => { s.hidden = n !== cur; });
      tabs.forEach((b, n) => { n === cur ? b.setAttribute('aria-current', 'step') : b.removeAttribute('aria-current'); b.classList.toggle('is-done', n < cur); });
      $('[data-prev]', form).style.visibility = cur ? 'visible' : 'hidden';
      $$('[data-next]', form).forEach(b => { b.textContent = cur === 3 ? addText : 'Continuer'; });
      add.hidden = cur !== 3;
      if (push) history.pushState({ step: cur }, '', '#etape-' + (cur + 1));
      if (focus) { $('h2', steps[cur]).focus({ preventScroll: true }); form.scrollIntoView({ block: 'start' }); }
    };
    const valid = () => { const q = $('#qty'); if (q.checkValidity()) return true; if (cur) show(0); q.reportValidity(); return false; };
    $('.strip', form).hidden = $('.lab__nav', form).hidden = $('.mobile-total', form).hidden = false;
    tabs.forEach((b, n) => b.addEventListener('click', () => { if (valid()) show(n); }));
    $('[data-prev]', form).addEventListener('click', () => show(cur - 1));
    $$('[data-next]', form).forEach(b => b.addEventListener('click', () => { if (!valid()) return; cur === 3 ? form.requestSubmit() : show(cur + 1); }));
    // Entrée fait avancer d'une étape au lieu de valider trop tôt
    form.addEventListener('keydown', e => { if (e.key === 'Enter' && e.target.matches('input')) { e.preventDefault(); if (cur < 3 && valid()) show(cur + 1); } });
    form.noValidate = true; form.addEventListener('submit', e => { if (!valid()) e.preventDefault(); });
    form.addEventListener('input', () => refresh(true));
    const fromHash = () => { const m = location.hash.match(/^#etape-([1-4])$/); return m ? m[1] - 1 : 0; };
    addEventListener('popstate', () => show(fromHash(), true, false));
    addEventListener('pageshow', () => refresh(false));
    refresh(false); show(fromHash(), false, false);
  }

  // Commande
  const co = $('#checkout');
  if (co) {
    $('#errors')?.focus();
    const total = $('#co-total');
    const sync = () => { const r = $('[name=retour]:checked', co)?.value; if (!r) return; $$('[data-for]', co).forEach(b => { b.hidden = b.dataset.for !== r; }); const ship = $('#ship'), c = r === 'domicile' ? +ship.dataset.ship : 0; ship.textContent = c ? eur(c) : 'Gratuit'; total.textContent = eur(+total.dataset.sub + c); };
    $$('[name=retour]', co).forEach(i => i.addEventListener('change', sync)); sync();
  }
  $('.js-print')?.addEventListener('click', () => print());

  // Calculateur de carnet
  const cf = $('#cf');
  if (cf) {
    const calc = () => {
      const n = Math.max(1, +cf.value || 1) * +$('#cu').value, plain = n * 8; let best = null;
      $$('#packs tbody tr').forEach(r => { r.classList.remove('is-best'); const size = +r.dataset.n, price = +r.dataset.p; if (size <= n * 2) { const cost = n * price / size; if (!best || cost < best.cost) best = { r, size, cost }; } });
      best?.r.classList.add('is-best');
      $('#co').textContent = best ? `Vous utilisez ${n} unités par an, soit ${eur(plain)} sans carnet. Le carnet de ${best.size} ramène ce coût à ${eur(Math.round(best.cost * 100) / 100)}.` : `Avec ${n} unités par an, un carnet expirerait avant d’être terminé. Restez au tarif simple : ${eur(plain)}.`;
    };
    $('#cf').addEventListener('input', calc); $('#cu').addEventListener('change', calc); calc();
  }
})();
