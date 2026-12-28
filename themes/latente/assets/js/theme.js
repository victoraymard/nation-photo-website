(() => {
  const $ = (s, c = document) => c.querySelector(s), $$ = (s, c = document) => [...c.querySelectorAll(s)];
  const eur = n => new Intl.NumberFormat('fr-FR', { style: 'currency', currency: 'EUR', minimumFractionDigits: n % 1 ? 2 : 0, maximumFractionDigits: 2 }).format(n);
  document.documentElement.classList.add('js');

  // Menu mobile
  const mb = $('.menu-btn'), nav = $('#nav');
  const menu = open => { mb.setAttribute('aria-expanded', open); mb.textContent = open ? 'Fermer' : 'Menu'; nav.classList.toggle('is-open', open); };
  mb?.addEventListener('click', () => menu(mb.getAttribute('aria-expanded') !== 'true'));
  if (mb) $('.site-header').addEventListener('keydown', e => { if (e.key === 'Escape' && nav.classList.contains('is-open')) { menu(false); mb.focus(); } });

  // Le menu s'efface en descendant et revient dès qu'on remonte 
  const head = $('.site-header');
  if (head) { let last = scrollY; addEventListener('scroll', () => { const y = Math.max(0, scrollY); head.classList.toggle('is-floating', y > 8); if (Math.abs(y - last) < 6) return; head.classList.toggle('is-away', y > last && y > head.offsetHeight * 2 && !nav.classList.contains('is-open') && !head.classList.contains('is-finding')); last = y; }, { passive: true }); }

  // Ce qui se lit dans l'ordre (étapes, tirages, question puis réponse) se pose dans l'ordre, une seule fois.
  // Le formulaire reste visible d'emblée. Rien n'est masqué sans JS, si l'élément est déjà passé, ou si l'on préfère moins d'animations.
  const order = $$('.js-order > :not(form)').filter(e => e.getBoundingClientRect().top > innerHeight);
  if (order.length && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
    const css = getComputedStyle(document.documentElement), duration = parseFloat(css.getPropertyValue('--mv-l')) * 1000, easing = css.getPropertyValue('--ease').trim();
    const io = new IntersectionObserver(all => all.filter(x => x.isIntersecting || x.boundingClientRect.bottom < 0).forEach(({ target: e, isIntersecting }, i) => {
      io.unobserve(e); e.classList.remove('is-below');
      if (isIntersecting) e.animate([{ opacity: 0, transform: 'translateY(1rem)' }, { opacity: 1, transform: 'none' }], { duration, easing, delay: i * 90, fill: 'backwards' });
    }), { rootMargin: '0px 0px -10% 0px' });
    order.forEach(e => { e.classList.add('is-below'); io.observe(e); });
  }

  // Recherche : elle se déplie dans le menu et répond pendant la frappe, sans changer de page
  const finder = $('#finder');
  if (finder) {
    const form = $('#search'), field = $('#s'), out = $('#finder-out'), openers = $$('.js-find'), main = $('.finder-btn'); let opener = main, timer, call, shown = field.value.trim();
    const keep = s => history.replaceState({ ...history.state, find: s }, '');
    const find = open => {
      finder.hidden = !open; head.classList.toggle('is-finding', open); openers.forEach(b => b.setAttribute('aria-expanded', open)); main.setAttribute('aria-label', open ? 'Fermer la recherche' : 'Rechercher');
      if (open) { menu(false); head.classList.remove('is-away'); keep(field.value); } else { clearTimeout(timer); keep(null); }
    };
    const load = async () => {
      clearTimeout(timer); const s = field.value.trim(); keep(s); if (s === shown) return;
      call?.abort(); const c = call = new AbortController();
      try { const r = await fetch('/recherche/resultats?' + new URLSearchParams({ s }), { signal: c.signal }); if (!r.ok) throw 0; const html = await r.text(); if (c !== call) return; out.innerHTML = html; out.scrollTop = 0; shown = s; }
      catch { if (c === call) { shown = null; out.innerHTML = '<div class="wrap"><p role="alert">La recherche ne répond pas. Réessayez dans un instant.</p></div>'; } }
    };
    openers.forEach(b => { b.type = 'button'; b.addEventListener('click', () => { const open = b !== main || finder.hidden; if (open) opener = b; find(open); (open ? field : opener).focus({ preventScroll: true }); }); });
    field.addEventListener('input', () => { clearTimeout(timer); timer = setTimeout(load, 180); });
    form.addEventListener('submit', e => { e.preventDefault(); load(); });
    head.addEventListener('keydown', e => { if (e.key === 'Escape' && !finder.hidden) { e.preventDefault(); find(false); opener.focus({ preventScroll: true }); } });
    document.addEventListener('click', e => { if (!finder.hidden && !e.composedPath().some(n => n === head || openers.includes(n))) find(false); });
    head.addEventListener('focusout', e => { if (!finder.hidden && e.relatedTarget && !head.contains(e.relatedTarget) && !openers.includes(e.relatedTarget)) find(false); });
    mb.addEventListener('click', () => { if (!finder.hidden) find(false); });
    // Retour depuis une fiche : la recherche se retrouve comme on l'a laissée
    if (typeof history.state?.find === 'string') { field.value = history.state.find; find(true); load(); } else if (!finder.hidden) find(true);
  }

  // Cookies : le choix ne recharge pas la page, pour ne pas perdre un parcours en cours
  const ck = $('.consent form');
  ck?.addEventListener('submit', async e => { e.preventDefault(); const d = new FormData(ck, e.submitter); d.append('js', '1'); try { if (!(await fetch('/cookies', { method: 'POST', body: d })).ok) throw 0; $('.consent').remove(); $('#contenu').focus({ preventScroll: true }); } catch { ck.submit(); } });

  // Afficher ou masquer un mot de passe
  $$('.js-pw').forEach(b => { b.hidden = false; b.addEventListener('click', () => { const i = $('#' + b.getAttribute('aria-controls')), on = i.type === 'password'; i.type = on ? 'text' : 'password'; b.setAttribute('aria-pressed', on); }); });

  // Filtres : un clic ailleurs ou Échap referme la liste ouverte
  document.addEventListener('click', e => $$('.pop[open]').forEach(d => { if (!d.contains(e.target)) d.open = false; }));
  document.addEventListener('keydown', e => { const d = e.key === 'Escape' && $('.pop[open]'); if (d) { d.open = false; $('summary', d).focus(); } });
  const tab = $('.types [aria-current]'); if (tab) { const u = tab.closest('ul'); u.scrollLeft = tab.offsetLeft - u.offsetLeft - 40; }

  // Aide au choix : 3 secondes sans clic, défilement ni clavier, et le bouton passe au jaune (il le reste ensuite)
  const help = $('.cat-head__help');
  if (help) {
    const acts = ['pointerdown', 'scroll', 'wheel', 'keydown', 'visibilitychange']; let idle;
    const wait = () => { clearTimeout(idle); if (!document.hidden) idle = setTimeout(() => { help.classList.add('is-idle'); acts.forEach(a => document.removeEventListener(a, wait)); }, 3000); };
    acts.forEach(a => document.addEventListener(a, wait, { passive: true })); wait();
  }

  // Ajout au panier sans quitter la page ; sans JavaScript, le formulaire mène au panier
  const added = $('.added__in'), closeAdded = () => { added.hidden = true; };
  let from;
  $$('.js-add').forEach(f => f.addEventListener('submit', async e => {
    e.preventDefault(); if (f.dataset.busy) return; f.dataset.busy = 1; from = e.submitter;
    const d = new FormData(f); d.append('js', '1');
    try {
      const r = await fetch(f.action, { method: 'POST', body: d }); if (!r.ok) throw 0;
      const c = await r.json(), n = $('.cart-link__n');
      n.firstChild.textContent = c.count; $('.vh', n).textContent = c.count > 1 ? ' articles' : ' article';
      added.hidden = false; $('[data-added-name]').textContent = `${c.name} est dans le panier`;
      $('[data-added-text]').textContent = `Quantité : ${c.qty}. Total ${c.quote ? 'provisoire ' : ''}du panier : ${eur(c.total)}`;
    } catch { f.submit(); } finally { delete f.dataset.busy; }
  }));
  $('[data-added-close]')?.addEventListener('click', () => { closeAdded(); from?.focus({ preventScroll: true }); });
  added?.closest('.added').addEventListener('keydown', e => { if (e.key === 'Escape') { closeAdded(); from?.focus({ preventScroll: true }); } });

  // Quantité : moins et plus
  $$('.qty [data-step]').forEach(b => { const i = $('input', b.parentNode); b.hidden = false; b.addEventListener('click', () => { i.value = Math.max(1, Math.min(+i.max, (+i.value || 1) + +b.dataset.step)); i.dispatchEvent(new Event('input', { bubbles: true })); }); });

  // Panier : chaque quantité est enregistrée dès qu'elle change. Le reste de la page ne bouge pas, pour garder le focus et le clic en cours.
  const basket = $('#cart');
  if (basket) {
    let wait, turn = 0;
    // À 1, le moins devient une corbeille, au même endroit. Un court délai évite qu'un double-clic sur le moins retire l'article.
    const bins = $$('.qty', basket).map(box => { const i = $('input', box), less = $('[data-step="-1"]', box), bin = $('.qty__bin', box); let since = 0;
      bin.addEventListener('click', e => { if (Date.now() - since < 500) e.preventDefault(); });
      return () => { const one = i.value !== '' && +i.value <= 1, had = document.activeElement; if (one && bin.hidden) since = Date.now(); bin.hidden = !one; less.hidden = one; if (one && had === less) bin.focus(); }; });
    const sync = () => bins.forEach(f => f()); basket.addEventListener('input', sync); addEventListener('pageshow', sync); sync();
    basket.addEventListener('input', () => { clearTimeout(wait); wait = setTimeout(async () => {
      if (!basket.checkValidity()) return; const me = ++turn;
      try {
        const r = await fetch(basket.getAttribute('action'), { method: 'POST', body: new FormData(basket) }); if (!r.ok) throw 0;
        const d = new DOMParser().parseFromString(await r.text(), 'text/html'); if (me !== turn) return;
        if (!$('#cart', d)) throw 0;
        const swap = (s, a = document, b = d) => { const x = $(s, a), y = $(s, b); if (x && y) x.replaceChildren(...y.childNodes); };
        $$('.line', basket).forEach(l => { const n = $(`.line[data-key="${l.dataset.key}"]`, d); if (n) { swap('.line__info ul', l, n); swap('.line__total', l, n); } });
        ['[data-tips]', '.recap dl', '.recap__total', '.cart-link__n'].forEach(s => swap(s)); $('#cart-live').textContent = $$('.recap__total > *').map(x => x.textContent).join(' : ');
      } catch { if (me === turn) basket.submit(); }
    }, 350); });
    basket.addEventListener('submit', () => { clearTimeout(wait); turn++; });
  }

  // Fiche produit : galerie, bouton d'achat toujours à portée sur mobile
  const pq = $('#pq');
  if (pq) {
    const track = $('.gallery__track'), views = $$('.gallery__nav a'), calm = matchMedia('(prefers-reduced-motion: reduce)');
    const mark = () => { const i = Math.round(track.scrollLeft / track.clientWidth); views.forEach((a, n) => n === i ? a.setAttribute('aria-current', 'true') : a.removeAttribute('aria-current')); };
    views.forEach((a, n) => a.addEventListener('click', e => { e.preventDefault(); track.scrollTo({ left: n * track.clientWidth, behavior: calm.matches ? 'auto' : 'smooth' }); }));
    track.addEventListener('scroll', mark, { passive: true }); mark();
    const bar = $('.buybar');
    new IntersectionObserver(([x]) => { bar.hidden = x.isIntersecting || x.boundingClientRect.top > 0; document.body.classList.toggle('has-buybar', !bar.hidden); }).observe($('#buy'));
  }

  // Hero : une scène par étape du labo. Le curseur porte l'avancement ; pour le tirage, c'est le mouvement qui le fait monter.
  const rev = $('#rev');
  if (rev) {
    const frame = rev.closest('.reveal__frame'), hint = $('[data-hint]'), ask = hint.textContent;
    const paint = () => {
      const v = +rev.value, done = v >= 97 && !!hint.dataset.done;
      frame.style.animation = 'none'; frame.style.setProperty('--x', v + '%'); frame.style.setProperty('--n', v); frame.classList.toggle('is-done', done);
      const text = done ? hint.dataset.done : ask; if (hint.textContent !== text) hint.textContent = text;
      rev.setAttribute('aria-valuetext', done ? hint.dataset.done : `${v} % ${rev.dataset.unit}`);
    };
    rev.addEventListener('input', paint);
    if (frame.matches('.sc--tirage')) {
      let last = null, sum = +rev.value;
      rev.addEventListener('input', () => { sum = +rev.value; });
      frame.addEventListener('pointermove', e => {
        const r = frame.getBoundingClientRect();
        if (last !== null) { sum = Math.min(100, sum + Math.abs(e.clientX - last) / r.width * 28); rev.value = sum; paint(); }
        last = e.clientX; frame.style.setProperty('--d', ((e.clientX - r.left) / r.width * 2 - 1).toFixed(3));
      });
      ['pointerleave', 'pointercancel', 'pointerup'].forEach(n => frame.addEventListener(n, () => { last = null; }));
    }
  }

  // Parcours : même mécanique pour les quatre. Une question ouverte, les réponses restent visibles et modifiables.
  const root = $('[data-funnel]'), low = s => s.toLowerCase(), cap = s => s.charAt(0).toUpperCase() + s.slice(1);
  const picked = n => { const i = $$(`[name=${n}]:checked`, root).find(x => !x.closest('fieldset[hidden]')); return i ? ($('.opt__t', i.closest('label')) || $('span', i.closest('label'))).textContent : ''; };
  const funnel = ({ refresh, answers, end, check = () => -1, done }) => {
    const steps = $$('.q', root), next = $('[data-next]', root), nav = next.parentNode, seen = new Set(root.hasAttribute('data-free') ? steps.keys() : [0]), calm = matchMedia('(prefers-reduced-motion: reduce)');
    let cur = 0;
    const left = () => { const o = [...steps.keys()].map(i => (cur + 1 + i) % steps.length); return o.find(i => !seen.has(i) && !steps[i].hidden) ?? -1; };
    const paint = () => {
      refresh(cur);
      // Une étape s'ouvre au clic seulement après avoir été atteinte avec « Continuer »
      steps.forEach((s, i) => { const on = i === cur, b = $('.q__b', s); b.disabled = !seen.has(i); s.classList.toggle('is-open', on); s.classList.toggle('is-done', !on && seen.has(i)); b.setAttribute('aria-expanded', on); on ? b.setAttribute('aria-disabled', 'true') : b.removeAttribute('aria-disabled'); $('[data-answer]', s).textContent = seen.has(i) ? answers[i]() : ''; });
      next.textContent = left() < 0 ? end() : 'Continuer';
    };
    const open = i => {
      cur = i; seen.add(i); $('.q__body', steps[i]).append(nav); paint(); $('.q__b', steps[i]).focus({ preventScroll: true });
      // La question ouverte se place sous l'en-tête, ou sous l'aperçu quand il reste collé en haut (mobile)
      const st = $('.stage--live', root), css = st && getComputedStyle(st), top = $('.q__b', steps[i]).getBoundingClientRect().top, gap = css?.position === 'sticky' ? st.offsetHeight + 8 : 96;
      if (top < gap || $('.q__body', steps[i]).getBoundingClientRect().bottom > innerHeight) scrollBy({ top: top - gap, behavior: calm.matches ? 'auto' : 'smooth' });
    };
    // Une réponse manquante se signale à son étape, avant d'ouvrir la suivante
    const forward = () => { const bad = check(false, seen); if (bad === cur) return check(true, seen); const n = left(); if (n >= 0) return open(n); if (bad >= 0) { if (bad !== cur) open(bad); return check(true, seen); } done(); };
    if ($('#add')) $('#add').hidden = true; nav.hidden = false; $('.q__body', steps[0]).append(nav);
    steps.forEach((s, i) => $('.q__b', s).addEventListener('click', () => { if (i !== cur) open(i); }));
    next.addEventListener('click', forward);
    root.addEventListener('keydown', e => { if (e.key === 'Enter' && e.target.matches('.cfg input:not([type=file])')) { e.preventDefault(); forward(); } });
    let was; root.addEventListener('input', () => { paint(); const t = $('#sum-t')?.textContent; if (t && t !== was) say('Total : ' + t); was = t; });
    addEventListener('pageshow', paint); paint(); return paint;
  };
  const rows = list => $('#sum').replaceChildren(...list.map(([a, b]) => { const d = document.createElement('div'), t = document.createElement('dt'), v = document.createElement('dd'); t.textContent = a; v.textContent = b; d.append(t, v); return d; }));
  const total = t => { $('#sum-t').textContent = t; $('[data-total]', root).textContent = t; };
  let timer; const say = t => { clearTimeout(timer); timer = setTimeout(() => { $('#live').textContent = t; }, 500); };

  const lab = $('#lab');
  if (lab) {
    const rules = JSON.parse($('#rules').textContent), v = n => lab.elements[n].value, table = $('#stage'), list = a => a.length > 1 ? a.slice(0, -1).join(', ') + ' et ' + a.at(-1) : a[0];
    const refresh = () => {
      const fast = v('drop') === 'boutique' && v('process') === 'c41' && v('treat') === 'standard' && v('format') !== 'autre';
      $('#shop-h').textContent = $('#shop').selectedOptions[0].dataset.h; $('#exp-d').textContent = fast ? '1 h en boutique' : '48 h au labo';
      const jet = v('format') === 'jetable', other = v('format') === 'autre';
      $$('[name=process]', lab).forEach(i => { i.disabled = jet && ['e6', 'ecn2'].includes(i.value); if (i.disabled && i.checked) $('[name=process][value=c41]', lab).checked = true; });
      $$('[data-if]', lab).forEach(b => { const [, n, op, x] = b.dataset.if.match(/^(\w+)(!?=)(\w+)$/); b.hidden = (v(n) === x) !== (op === '='); });
      const e = v('process') === 'e6' || v('treat') === 'manuel' ? 2 : 1, images = v('scan') !== 'aucun' || v('prints') !== 'aucun', exp = e + (images ? e : 0);
      const p = rules.process[v('process')], s = rules.scan[v('scan')], t = rules.prints[v('prints')], l = [['Développement ' + low(p[0]), e]];
      if (s[2]) l.push(['Scan ' + (v('scan') === 'hd' ? 'HD' : low(s[0])), s[2]]);
      if (t[2]) l.push([v('prints') === 'lecture' ? 'Tirages de lecture' : 'Tirages ' + t[0], t[2]]);
      if (v('speed') === 'express') l.push(['Express ' + (fast ? '1 h' : '48 h'), exp]);
      const unit = l.reduce((a, x) => a + x[1], 0) * 8, q = Math.min(20, Math.max(1, parseInt(v('qty'), 10) || 1)), sum = other ? 'Sur devis' : eur(unit * q);
      rows(l.map(x => [x[0], other ? 'À confirmer' : eur(x[1] * 8)])); $('#exp-p').textContent = '+ ' + eur(exp * 8);
      $('#sum-q').textContent = q + (q > 1 ? ' films' : ' film'); $('#sum-u').textContent = other ? '' : ', ' + eur(unit) + ' par film'; total(sum);
      $('#quote').hidden = !(other || ['pousse', 'croise', 'inversible'].includes(v('treat')));
    };
    // La table lumineuse et sa légende suivent les choix
    const show = () => {
      // Autre format : le dessin et le film de la table suivent le type choisi, 110 au départ
      const kind = v('format') === 'autre' ? v('other') : '', sheet = ['4x5', '8x10'].includes(kind);
      $$('[data-other]', lab).forEach(i => { i.hidden = i.dataset.other !== v('other'); });
      const c = { 'is-bw': v('process') === 'bw', 'is-e6': v('process') === 'e6', 'is-120': v('format') === '120', 'is-110': kind === '110', 'is-126': kind === '126', 'is-127': kind === '127', 'is-sheet': sheet, 'is-8x10': kind === '8x10', 'is-roll': v('cut') === 'rouleau', 'no-film': v('cut') === 'aucun', 'no-scan': v('scan') === 'aucun', 'no-prints': v('prints') === 'aucun', 'is-margin': v('margin') === 'avec', 'is-mat': v('finish') === 'mat', 'size-lecture': v('prints') === 'lecture', 'size-13x19': v('prints') === '13x19' };
      Object.entries(c).forEach(([k, on]) => table.classList.toggle(k, on));
      const film = v('process') === 'e6' ? 'vos diapositives' : 'vos négatifs', g = [];
      if (v('cut') !== 'aucun') g.push(film + (sheet ? '' : v('cut') === 'rouleau' ? (v('process') === 'e6' ? ' non coupées' : ' non coupés') : ' en bandes'));
      if (v('scan') !== 'aucun') g.push('vos scans ' + { standard: 'standard', hd: 'HD', expert: 'sur mesure' }[v('scan')]);
      if (v('prints') !== 'aucun') g.push(v('prints') === 'lecture' ? 'vos tirages de lecture' : 'vos tirages ' + picked('prints'));
      $('#get').textContent = g.length ? list(g) + '.' : 'rien pour l’instant. Gardez vos négatifs, ou ajoutez un scan ou des tirages.'; return g.length;
    };
    const qty = $('#qty'), addLabel = $('#add').textContent;
    funnel({ refresh: () => { refresh(); if (show()) $('#nothing').textContent = ''; }, end: () => addLabel, done: () => lab.requestSubmit(),
      // « Rien à recevoir » ne se juge qu'une fois les tirages proposés, à l'étape suivante
      check: (tell, seen) => { if (!qty.checkValidity()) { if (tell) qty.reportValidity(); return 0; } if (show() || !seen.has(3)) return -1; if (tell) { $('#nothing').textContent = 'Vous ne recevriez rien. Gardez vos négatifs, ou ajoutez un scan ou des tirages.'; $('[name=cut]:checked', lab).focus(); } return 2; },
      answers: [() => (v('format') === 'autre' ? $('#other').selectedOptions[0].textContent : picked('format')) + (+qty.value > 1 ? ' × ' + qty.value : ''), () => picked('process') + (v('treat') === 'standard' ? '' : ', ' + low($('#treat').selectedOptions[0].textContent.replace(/ \(.*/, ''))), () => (v('scan') === 'aucun' ? 'Pas de scan' : 'Scan ' + (v('scan') === 'hd' ? 'HD' : low(picked('scan')))) + ', négatifs ' + low(picked('cut')), () => picked('prints') + (v('prints') === 'aucun' ? '' : ', ' + low(picked('finish')) + (v('margin') === 'avec' ? ', avec marge' : '')), () => (v('drop') === 'boutique' ? 'Boutique ' + $('#shop').selectedOptions[0].textContent.split(',')[0] : picked('drop')) + ', ' + low(picked('speed'))] });
  }

  const work = $('#work');
  if (work) {
    // Carte cadeau : choisie à la place d'une date, elle remplace horaire, film et matériel
    const isGift = () => $('[name=date]:checked', work)?.value === 'cadeau', cards = n => n + (n > 1 ? ' cartes cadeaux' : ' carte cadeau');
    const refresh = () => {
      const t = $('[name=type]:checked', work), pick = box => { if (!$('input:checked', box) || $('input:checked', box).closest('[hidden]')) { const i = $$('input', box).find(x => !x.closest('[hidden]')); if (i) i.checked = true; } };
      const gift = isGift(); $('[data-if]', work).hidden = gift || t.value !== 'dev'; $('#tip').hidden = $('#dispo').hidden = gift;
      $$('.days label[data-type]', work).forEach(l => { l.hidden = l.dataset.type !== t.value; if (l.hidden) $('input', l).checked = false; });
      $$('[data-slots]', work).forEach(f => { f.hidden = gift || f.dataset.slots !== t.value; }); if (!gift) pick($('[data-slots]:not([hidden])', work));
      $('#bring').textContent = t.dataset.bring; $('#max').textContent = t.dataset.max;
      const n = +$('[name=places]:checked', work).value;
      $('#t-date').textContent = gift ? 'Carte cadeau' : picked('date') || 'Choisissez votre mardi'; if (picked('date')) $('#date-err').textContent = ''; $('#t-name').textContent = gift ? 'Une place d’atelier' : picked('type'); $('#t-hour').textContent = gift ? 'À la date de son choix' : picked('slot');
      $('[aria-controls=q3-b] .q__q', work).textContent = gift ? 'Combien de cartes ?' : 'Combien serez-vous ?';
      rows([[gift ? cards(n) : n > 1 ? n + ' places' : '1 place', eur(50) + (n > 1 ? ' chacune' : '')]]); total(eur(50 * n));
    };
    const addLabel = $('#add').textContent;
    funnel({ refresh, end: () => addLabel, done: () => work.requestSubmit(),
      check: tell => { if (picked('date')) return -1; if (tell) { $('#date-err').textContent = 'Choisissez une date pour réserver.'; $('.days label:not([hidden]) input', work).focus(); } return 1; },
      answers: [() => picked('type'), () => isGift() ? 'Carte cadeau' : picked('date') ? cap(picked('date')) + ', ' + picked('slot') : 'À choisir', () => { const n = +picked('places'); if (isGift()) return cards(n); return n + (n > 1 ? ' places' : ' place') + ($('[name=type]:checked', work).value === 'dev' ? ($('[name=after]:checked', work).value === 'scan' ? ', film laissé au labo' : ', film emporté') : ''); }] });
  }

  const find = $('#find');
  if (find) {
    // Mêmes règles que Catalog::find : le nombre annoncé est celui du rayon
    const v = n => find.elements[n].value, films = JSON.parse($('#films').textContent), steps = $$('.q').slice(1), inIso = (n, k) => !k || (k === 'bas' ? n > 0 && n < 200 : k === 'haut' ? n > 400 : n >= 200 && n <= 400);
    // Couleur au départ. Sans JavaScript, « Les deux » reste coché, pour ne pas filtrer un rendu qui n'existe pas
    $('[name=process][value=c41]', find).defaultChecked = true;
    let found = 0, wish = v('process');
    // Le rendu voulu est gardé : s'il manque pour un film, on propose le premier disponible, puis on y revient dès que possible
    find.addEventListener('input', e => { if (e.target.name === 'process') wish = e.target.value; }); addEventListener('pageshow', () => { wish = v('process'); });
    const match = (iso, p) => films.filter(f => f[0] === v('type') && inIso(f[1], iso) && (!p || f[2] === p)), inst = () => v('type') === 'film-instantane';
    const refresh = cur => {
      const count = (n, fn) => $$(`[name=${n}]`, find).forEach(i => { const c = fn(i.value).length; i.disabled = !c; $('[data-n]', i.closest('label')).textContent = c ? c + (c > 1 ? ' films' : ' film') : 'Aucun'; if (!c && i.checked) $(`[name=${n}][value=""]`, find).checked = true; });
      steps.forEach(q => { q.hidden = inst(); });
      if (!inst()) { count('iso', x => match(x, '')); $(`[name=process][value="${wish}"]`, find).checked = true; count('process', x => match(v('iso'), x)); if (v('process') !== wish) $$('[name=process]', find).find(i => !i.disabled).checked = true; }
      found = (inst() ? match('', '') : match(v('iso'), v('process'))).length;
      // L'image répond à la question ouverte : le format, puis la lumière, puis le rendu
      const light = { bas: 'gold1', moyen: 'pos', haut: 'portra1' }[v('iso')], look = !cur ? 'f' + v('type') : cur === 1 ? light || 'jour-nuit' : { bw: 'labo3', c41: light || 'pos' }[v('process')] || 'deux';
      $$('.look').forEach(l => { l.hidden = l.dataset.look !== look; if (!l.hidden) $('#get').textContent = cur === 2 && v('process') === 'c41' ? 'En couleur' : l.dataset.cap; });
    };
    funnel({ refresh, end: () => found > 1 ? `Voir les ${found} pellicules` : 'Voir la pellicule', answers: [() => picked('type'), () => picked('iso'), () => picked('process')],
      done: () => { const q = new URLSearchParams({ type: v('type') }); if (!inst()) ['iso', 'process'].forEach(n => { if (v(n)) q.set(n, v(n)); }); location.assign(find.getAttribute('action') + '?' + q); } });
  }

  const pr = $('#prints');
  if (pr) {
    const v = n => pr.elements[n].value, files = [], stage = $('#stage'), demo = $$('.sheet img').map(i => i.src), copies = $('#pqty'), kept = +pr.dataset.kept, keep = () => kept > 0 && !files.length, paper = { fineart: 'Imprimé sur papier Hahnemühle.', poster: 'Imprimé sur papier Kodak Lustre.' };
    const quality = f => { const s = $('[name=format]:checked', pr), d = Math.min(Math.max(f.w, f.h) / Math.max(s.dataset.w, s.dataset.h), Math.min(f.w, f.h) / Math.min(s.dataset.w, s.dataset.h)) * 2.54 * (v('type') === 'pelemele' ? 2 : 1); return d < 120 ? ['Risque d’être floue à ce format', true] : d < 200 ? ['Correcte à ce format', false] : ['Nette à ce format', false]; };
    const refresh = () => {
      const type = v('type'); $$('[data-type]', pr).forEach(b => { b.hidden = b.dataset.type !== type; });
      if (!v('format').startsWith(type + ':')) $(`[data-type=${type}] input`, pr).checked = true;
      const collage = type === 'pelemele', fixed = paper[type]; $('#copies').hidden = !collage && !keep(); pr.elements.photos.value = files.length || kept; if ($('#kept')) $('#kept').hidden = !keep(); $('#paper').hidden = !fixed; $('#paper').textContent = fixed || ''; $('.extra--segs fieldset', pr).hidden = !!fixed;
      if (!collage && !keep()) copies.value = Math.max(1, files.reduce((a, f) => a + f.n, 0));
      const q = Math.max(1, Math.min(500, parseInt(copies.value, 10) || 1)), s = $('[name=format]:checked', pr), d = type !== 'classique' ? 0 : q > 100 ? .3 : q > 60 ? .2 : q > 30 ? .1 : 0, sum = s.dataset.price * (1 - d) * q;
      const l = [[picked('type') + ' ' + picked('format'), eur(+s.dataset.price)], ['Quantité', files.length || collage || keep() ? String(q) : '1']]; if (d) l.push(['Remise quantité', '− ' + d * 100 + ' %']); rows(l); total(eur(Math.round(sum * 100) / 100)); $('#deal').hidden = type !== 'classique';
      const own = files.length ? files : null, imgs = $$('.sheet img'), land = (own ? own[0].w / own[0].h : 1.5) >= 1, a = Math.min(s.dataset.w, s.dataset.h), b = Math.max(s.dataset.w, s.dataset.h), flat = type !== 'calendrier' && land, ratio = flat ? b / a : a / b;
      // La taille à l'écran suit le format, en écart resserré : un 60×90 paraît plus grand qu'un 10×15, sans sortir de la table
      const tall = Math.min(50, 22 + 7.4 * Math.log2(b / 7)), k = Math.min(tall * ratio, 88);
      stage.style.setProperty('--sw', k.toFixed(1) + 'cqw'); stage.style.setProperty('--sr', ratio);
      Object.entries({ 'is-mat': v('finish') === 'mat' || !!fixed, 'is-margin': v('margin') === 'avec', 'is-calendrier': type === 'calendrier', 'is-pelemele': collage }).forEach(([c, on]) => stage.classList.toggle(c, on));
      imgs.forEach((im, i) => { const src = own ? own[i % own.length].url : demo[i]; if (im.src !== src) im.src = src; });
      $('#get').textContent = `${picked('type')} ${picked('format')} cm, ${fixed ? 'papier ' + (type === 'poster' ? 'Kodak Lustre' : 'Hahnemühle') : low(picked('finish'))}${v('margin') === 'avec' ? ', marge blanche' : ''}`; $('[data-pick]').textContent = own ? 'Ajouter des photos' : 'Essayer avec ma photo';
      $$('#thumbs li').forEach((li, i) => { const [t, bad] = quality(files[i]), e = $('.sharp', li); e.textContent = t; e.classList.toggle('is-low', bad); $('input', li).hidden = collage; });
    };
    const draw = () => {
      const ul = $('#thumbs'); ul.hidden = !files.length;
      ul.replaceChildren(...files.map((f, i) => { const li = document.createElement('li'), im = new Image(), p = document.createElement('p'), q = document.createElement('span'), n = document.createElement('input'), x = document.createElement('button'); im.src = f.url; im.alt = ''; p.append(f.name.slice(0, 28), document.createElement('br'), q); q.className = 'sharp'; Object.assign(n, { type: 'number', min: 1, max: 99, value: f.n }); n.setAttribute('aria-label', 'Exemplaires de ' + f.name); n.addEventListener('input', () => { f.n = Math.max(1, Math.min(99, parseInt(n.value, 10) || 1)); }); x.type = 'button'; x.textContent = '×'; x.setAttribute('aria-label', 'Retirer ' + f.name); x.addEventListener('click', () => { URL.revokeObjectURL(f.url); files.splice(i, 1); draw(); $('#files').focus(); }); li.append(im, p, n, x); return li; })); paint();
    };
    $('#files').addEventListener('change', async e => { const picked = [...e.target.files]; e.target.value = ''; const bad = [];
      for (const f of picked) { try { if (!/^image\/(jpeg|png|webp)$/.test(f.type)) throw 0; const b = await createImageBitmap(f); files.push({ name: f.name, url: URL.createObjectURL(f), w: b.width, h: b.height, n: 1 }); b.close(); } catch { bad.push(f.name); } }
      $('#file-err').textContent = bad.length ? 'Impossible de lire ' + bad.join(', ') + '. Utilisez un fichier JPEG, PNG ou WebP.' : ''; draw(); say(files.length + ' photos ajoutées. Total : ' + $('#sum-t').textContent); });
    $('[data-pick]').addEventListener('click', () => $('#files').click());
    const addLabel = $('#add').textContent;
    const paint = funnel({ refresh, end: () => addLabel, done: () => pr.requestSubmit(),
      check: tell => { const min = v('type') === 'pelemele' ? 2 : 1; const n = files.length || kept; if (n >= min && copies.checkValidity()) return -1; if (tell) { if (n >= min) copies.reportValidity(); else { $('#file-err').textContent = min === 2 ? 'Ajoutez au moins deux photos pour composer un pêle-mêle.' : 'Ajoutez au moins une photo pour continuer.'; $('#files').focus(); } } return 3; },
      answers: [() => picked('type'), () => picked('format') + ' cm', () => (paper[v('type')] ? 'Papier ' + (v('type') === 'poster' ? 'Lustre' : 'Hahnemühle') : picked('finish')) + (v('margin') === 'avec' ? ', avec marge' : ', sans marge'), () => { const n = files.length || kept; return n ? n + (n > 1 ? ' photos' : ' photo') : 'À ajouter'; }] });
  }

  // Chat : réponses automatiques tirées de data/aide.json, puis relais vers une personne
  const chat = $('#chat');
  if (chat) {
    const log = $('.chat__log'), input = $('#chat-i');
    // L'aide passe d'abord ; ces sujets la complètent et renvoient vers la bonne page
    const kb = [
      ...JSON.parse($('#aide-data').textContent).map(x => [x.keys.join('|'), x.a, ...(x.link || ['/content/aide' + (x.id ? '#' + x.id : ''), 'Voir l’aide'])]),
      ['quel film ai|boite|c-?41|e-?6\\b|ecn|procede|type de film', 'Regardez la cartouche ou la boîte : C-41 pour la couleur, E-6 pour la diapositive, ECN-2 pour le cinéma. Rien d’écrit ? Choisissez Couleur et signalez-le au labo.', '/blog/lire-une-boite-de-pellicule', 'Lire une boîte de pellicule'],
      ['atelier|cours\\b|apprendre', 'Les ateliers ont lieu le mardi à 19 h, à Châtelet. Une place coûte 50 €, ou s’offre en carte cadeau.', '/parcours-ateliers', 'Réserver un atelier'],
      ['horaire|ouvert|ouvre|ferme|boutique|magasin|adresse|paris\\b|lyon', 'Les boutiques ouvrent du lundi au samedi à 10 h. Elles ferment à 19 h 30 à Paris et à 19 h à Lyon.', '/content/boutiques', 'Horaires et adresses'],
      ['prix|tarif|combien|cout|scan', 'Par film : développement 8 €, scan standard 8 €, scan HD 16 €. Un tirage 10×15 coûte 0,60 €.', '/content/tarifs', 'Voir les tarifs'],
      ['tirage|imprim|poster|calendrier|agrand', 'Les tirages commencent à 0,60 €. Vous choisissez le format, la finition, puis vos photos.', '/parcours-tirages', 'Tirer mes photos'],
      ['pellicules?\\b|iso\\b|achet|choisir', 'Trois questions suffisent pour trouver une pellicule adaptée à votre appareil.', '/parcours-pellicules', 'M’aider à choisir']
    ].map(([k, ...r]) => [new RegExp('\\b(?:' + k + ')', 'g'), ...r]);
    const human = /\b(?:parler a|vraie personne|quelqu.un|conseiller|humain|telephone|appeler|joindre|contacter)/;
    const msg = (t, me, link) => { const p = document.createElement('p'); p.className = 'msg' + (me ? ' msg--me' : ''); p.textContent = t; if (link) { const a = document.createElement('a'); a.href = link[0]; a.textContent = link[1]; p.append(a); } log.append(p); return p; };
    const person = () => { log.append($('#chat-human').content.cloneNode(true)); };
    // Le sujet qui partage le plus de mots avec la question l'emporte ; à égalité, le premier de la liste
    const settled = () => Promise.allSettled(chat.getAnimations().map(a => a.finished));
    const ask = t => {
      const mine = msg(t, true); reply(t); chat.classList.add('is-talking'); const top = () => { log.scrollTop = mine.offsetTop - log.offsetTop; }; top(); settled().then(top); // la question reste en haut, la réponse se lit depuis son début
    };
    const reply = t => {
      const n = t.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
      if (human.test(n)) return person();
      const [best, a] = kb.reduce((b, k) => { const c = new Set(n.match(k[0])).size; return c > b[0] ? [c, k] : b; }, [0]);
      if (best) msg(a[1], false, [a[2], a[3]]); else { msg('Je n’ai pas trouvé la réponse dans notre aide.'); person(); }
    };
    // Bulle : panneau non bloquant, Échap ou la croix rendent le focus à l'élément qui a ouvert le chat
    const bub = $('.js-chat'); let from = bub;
    // Le pied de page ouvre aussi le chat
    $$('.js-chat-open').forEach(b => { b.hidden = false; b.addEventListener('click', () => toggle(true, b)); });
    // La bulle grandit en panneau, puis le panneau se replie en bulle avant de se fermer
    const toggle = (open, by = bub) => {
      if (open) { from = by; chat.classList.remove('is-closing'); if (!chat.open) chat.show(); }
      else { chat.classList.add('is-closing'); settled().then(() => { if (chat.classList.contains('is-closing')) { chat.close(); chat.classList.remove('is-closing'); } }); }
      bub.setAttribute('aria-expanded', open); open ? input.focus({ preventScroll: true }) : from.focus();
    };
    bub.hidden = false; bub.addEventListener('click', () => toggle(!chat.open || chat.classList.contains('is-closing'))); $('.chat__close').addEventListener('click', () => toggle(false));
    chat.addEventListener('keydown', e => { if (e.key === 'Escape') { e.preventDefault(); e.stopPropagation(); toggle(false); } });
    $$('.chat__quick button').forEach(b => b.addEventListener('click', () => ask(b.textContent)));
    // Champ de la FAQ : la question part dans le chat, qui y répond
    $$('.js-ask').forEach(f => f.addEventListener('submit', e => { e.preventDefault(); const q = $('input', f), t = q.value.trim(); if (!t) { q.value = ''; return q.focus(); } toggle(true, q); ask(t); q.value = ''; }));
    // Quand ce champ est à l'écran, la bulle ferait doublon et le recouvrirait sur mobile
    $$('.js-ask').forEach(f => new IntersectionObserver(([x]) => { bub.hidden = x.isIntersecting && !chat.open; }).observe(f));
    $('.chat__form').addEventListener('submit', e => { e.preventDefault(); const t = input.value.trim(); if (t) { ask(t); input.value = ''; } });
  }

  // Devanture : le polaroid de la boutique entre par le bord de l'écran le plus proche du curseur
  // Les photos se chargent à l'approche de la section : un polaroid ne doit pas arriver vide
  const front = $('.front');
  if (front && matchMedia('(hover: hover) and (min-width: 56.01rem)').matches) new IntersectionObserver(([x], o) => { if (x.isIntersecting) { o.disconnect(); $$('.front__pola img', front).forEach(i => { i.loading = 'eager'; }); } }, { rootMargin: '600px' }).observe(front);
  $$('.front__shops li').forEach((li, i) => {
    const p = $$('.front__pola')[i], name = $('h3', li), link = $('a', li); if (!p) return;
    const hide = () => p.classList.remove('is-on');
    const show = x => {
      if (getComputedStyle(p).visibility === 'hidden') {
        const right = x > innerWidth / 2, rest = p.offsetParent.getBoundingClientRect().left + p.offsetLeft;
        p.style.transition = 'none'; p.classList.toggle('is-right', right);
        p.style.setProperty('--from', (right ? innerWidth - rest + 60 : -(rest + p.offsetWidth + 60)) + 'px');
        void p.offsetWidth; p.style.transition = '';
      }
      p.classList.add('is-on');
    };
    name.addEventListener('pointerenter', e => { if (e.pointerType !== 'touch') show(e.clientX); }); name.addEventListener('pointerleave', hide);
    link.addEventListener('focus', () => { if (link.matches(':focus-visible')) { const r = li.getBoundingClientRect(); show(r.left + r.width / 2); } }); link.addEventListener('blur', hide);
    document.addEventListener('keydown', e => { if (e.key === 'Escape') hide(); });
  });

  // Commande
  const co = $('#checkout');
  if (co) {
    $('#errors')?.focus();
    const total = $('#co-total');
    const sync = () => { const r = $('[name=retour]:checked', co)?.value; if (!r) return; $$('[data-for]', co).forEach(b => { b.hidden = b.dataset.for !== r; }); const ship = $('#ship'), c = r === 'domicile' ? +ship.dataset.ship : 0; ship.textContent = c ? eur(c) : 'Gratuit'; const sum = +total.dataset.sub + c; total.textContent = 'quote' in total.dataset && !sum ? 'Sur devis' : eur(sum); };
    $$('[name=retour]', co).forEach(i => i.addEventListener('change', sync)); sync();
  }
  $('.js-print')?.addEventListener('click', () => print());

  // Page introuvable : l'éclair part, la vue reste vierge
  $$('.blank__shot').forEach((b, i) => { let flash; b.addEventListener('click', () => {
    flash?.cancel(); flash = b.animate([{ backgroundColor: '#fff' }, { backgroundColor: '#fff', offset: .25 }, { backgroundColor: '#fff0' }], { duration: 450, easing: 'ease-out' });
    const s = $('.blank [role=status]'); s.textContent = ''; setTimeout(() => { s.textContent = `Rien n’apparaît : la vue ${i + 1} reste vierge.`; }, 100);
  }); });

  // Tarifs : une catégorie à la fois. Les blocs partagent la même place, donc rien ne bouge au changement
  const tabs = $$('.tabs a');
  if (tabs.length) {
    const show = hash => { const on = tabs.find(a => a.hash === hash) || tabs[0]; tabs.forEach(a => { const y = a === on; a.classList.toggle('is-on', y); a.setAttribute('aria-selected', y); a.tabIndex = y ? 0 : -1; $(a.hash).classList.toggle('is-on', y); }); };
    const pick = a => { history.replaceState(history.state, '', a.hash); show(a.hash); a.focus({ preventScroll: true }); };
    $('.tabs').setAttribute('role', 'tablist');
    tabs.forEach((a, i) => {
      const p = $(a.hash); a.setAttribute('role', 'tab'); a.setAttribute('aria-controls', p.id); p.setAttribute('role', 'tabpanel'); p.setAttribute('aria-labelledby', a.id);
      a.addEventListener('click', e => { if (e.metaKey || e.ctrlKey || e.shiftKey) return; e.preventDefault(); pick(a); });
      a.addEventListener('keydown', e => { const n = { ArrowRight: i + 1, ArrowLeft: i - 1, Home: 0, End: tabs.length - 1 }[e.key]; if (n !== undefined) { e.preventDefault(); pick(tabs[(n + tabs.length) % tabs.length]); } else if (e.key === ' ') { e.preventDefault(); pick(a); } });
    });
    addEventListener('hashchange', () => show(location.hash)); show(location.hash);
  }
})();
