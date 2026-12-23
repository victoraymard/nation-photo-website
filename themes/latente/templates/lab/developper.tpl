{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-lab{/block}
{block name='content'}
<div class="wrap lab">
  <header class="lab__head"><h1>Développer mes photos</h1><p>Quatre questions. Le prix se met à jour à chaque choix.</p></header>
  <form id="lab" class="lab__form" method="post" action="/panier/labo" data-start="{$start}">
    <input type="hidden" name="token" value="{$token}"><input type="hidden" name="key" value="{$key}">
    <nav class="strip" aria-label="Étapes" hidden><ol>{foreach ['Le film','Les images','Le papier','Le retour'] as $i => $n}<li><button type="button" data-go="{$i}"><span>{$i+1}</span>{$n}</button></li>{/foreach}</ol></nav>
    <div class="lab__steps">
      <section class="step" aria-labelledby="s0"><h2 id="s0" tabindex="-1">Quel film avez-vous ?</h2>
        <fieldset><legend>Format</legend><div class="opts opts--art">{foreach $lab.format as $k => $x}<label class="opt tone-{$x[2]}"><input type="radio" name="format" value="{$k}"{if $o.format == $k} checked{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[3]}</span></label>{/foreach}</div></fieldset>
        <fieldset><legend>Type de film</legend><div class="opts opts--2">{foreach $lab.process as $k => $x}<label class="opt"><input type="radio" name="process" value="{$k}"{if $o.process == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{($x[2]*8)|eur}</span></label>{/foreach}</div><p class="hint" id="jet-hint" hidden>Les appareils jetables contiennent un film couleur ou noir et blanc.</p></fieldset>
        <details><summary>Je ne sais pas quel film j’ai</summary><p>Cherchez « C-41 », « E-6 » ou « ECN-2 » sur la cartouche ou sur la boîte. Si vous ne trouvez rien et que le film est en couleur, choisissez Couleur et signalez-le au labo à la dernière étape. Pour un 110, un plan-film ou un Super 8, <a href="/content/aide#autres-formats">voyez l’aide</a>.</p></details>
        <div class="qty-row"><label for="qty">Nombre de films identiques</label><input id="qty" name="qty" type="number" inputmode="numeric" min="1" max="20" value="{$o.qty}" aria-describedby="qty-h"><p id="qty-h" class="hint">L’étiquette prépayée couvre environ 4 films par enveloppe.</p></div>
      </section>
      <section class="step" aria-labelledby="s1"><h2 id="s1" tabindex="-1">Que ferez-vous des images ?</h2>
        <fieldset><legend>Numérisation</legend><div class="opts opts--2">{foreach $lab.scan as $k => $x}<label class="opt"><input type="radio" name="scan" value="{$k}"{if $o.scan == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{if $x[2]}+ {($x[2]*8)|eur}{else}0 €{/if}</span></label>{/foreach}</div></fieldset>
        <figure class="crop" id="crop" hidden><div class="crop__in">{include file='_partials/scene.tpl'}</div><figcaption>Illustration : même détail agrandi selon la finesse du scan.</figcaption></figure>
      </section>
      <section class="step" aria-labelledby="s2"><h2 id="s2" tabindex="-1">Voulez-vous des tirages ?</h2>
        <fieldset><legend>Toutes les vues de la pellicule</legend><div class="opts opts--2">{foreach $lab.prints as $k => $x}<label class="opt opt--size"><input type="radio" name="prints" value="{$k}"{if $o.prints == $k} checked{/if}><i class="size size--{$k}" aria-hidden="true"></i><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{if $x[2]}+ {($x[2]*8)|eur}{else}0 €{/if}</span></label>{/foreach}</div></fieldset>
      </section>
      <section class="step" aria-labelledby="s3"><h2 id="s3" tabindex="-1">Comment vous les rendre ?</h2>
        <fieldset><legend>Délai</legend><div class="opts opts--2">{foreach $lab.speed as $k => $x}<label class="opt"><input type="radio" name="speed" value="{$k}"{if $o.speed == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p"{if $k == 'express'} id="exp-p"{/if}>{if $k == 'express'}dès + 8 €{else}0 €{/if}</span></label>{/foreach}</div></fieldset>
        <fieldset><legend>Vos négatifs</legend><div class="opts opts--2">{foreach $lab.cut as $k => $x}<label class="opt"><input type="radio" name="cut" value="{$k}"{if $o.cut == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span></label>{/foreach}</div></fieldset>
        <div class="field"><label for="note">Un mot pour le labo (facultatif)</label><textarea id="note" name="note" rows="3" maxlength="300" aria-describedby="note-h">{$o.note}</textarea><p id="note-h" class="hint">Film périmé, poussé, trouvé dans un grenier… 300 caractères maximum.</p></div>
      </section>
      <div class="lab__nav" hidden><button type="button" class="btn btn--line" data-prev>Retour</button><button type="button" class="btn" data-next>Continuer</button></div>
    </div>
    <aside class="pochette" aria-labelledby="poch-t">
      <div class="pochette__flap"></div>
      <h2 id="poch-t">Votre pochette</h2>
      <dl id="sum">{foreach $lines as $l}<div><dt>{$l[0]}</dt><dd>{$l[1]|eur}</dd></div>{/foreach}</dl>
      <p class="pochette__qty"><span id="sum-q">{$o.qty} film{if $o.qty > 1}s{/if}</span><span><span id="sum-u">{$unit|eur}</span> par film</span></p>
      <p class="pochette__total"><span>Total</span><strong id="sum-t">{($unit*$o.qty)|eur}</strong></p>
      <button class="btn btn--wide" type="submit" id="add">{if $key}Mettre à jour{else}Ajouter au panier{/if}</button>
      <p class="pochette__note">Film vierge ? Vous récupérez le montant en avoir, moins 3 € de traitement.</p>
    </aside>
    <div class="mobile-total" hidden><span>Total <strong id="mt">{($unit*$o.qty)|eur}</strong></span><button type="button" class="btn" data-next>Continuer</button></div>
    <p class="vh" role="status" id="live"></p>
  </form>
  <script type="application/json" id="rules">{$rules nofilter}</script>
</div>
{/block}
