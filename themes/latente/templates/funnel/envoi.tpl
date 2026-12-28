{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-cfg{/block}
{block name='content'}
<div class="wrap" data-funnel{if $key} data-free{/if}>
  <header class="cat-head cat-head--list"><div><h1>Faire développer mes films</h1><p>Composez votre commande : l’image et le prix suivent chacun de vos choix.</p></div></header>
  <form id="lab" class="cfg" method="post" action="/panier/labo"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="key" value="{$key}">
    <div class="cfg__qs">
      <section class="q is-open">{include file='funnel/step.tpl' n=1 t='Votre film' q='Quel film avez-vous ?'}<div class="q__body" id="q1-b">
        <fieldset><legend class="vh">Format</legend><div class="opts opts--v">{foreach $lab.format as $k => $x}<label class="opt"><input type="radio" name="format" value="{$k}"{if $o.format == $k} checked{/if}>{if $k == 'autre'}{foreach ['110'=>'cart110','126'=>'cart126','127'=>'roll','4x5'=>'sheet','8x10'=>'sheet'] as $t => $i}<span class="ill" data-other="{$t}"{if $o.other != $t} hidden{/if}>{include file='_partials/illustration.tpl' kind=$i iso=0}</span>{/foreach}{else}{include file='_partials/illustration.tpl' kind=$x[1] iso=0}{/if}<span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[3]}</span></label>{/foreach}</div></fieldset>
        <div class="pair"><div class="extra" data-if="format=autre"><label for="other">Lequel ?</label><select id="other" name="other">{foreach $lab.other as $k => $n}<option value="{$k}"{if $o.other == $k} selected{/if}>{$n}</option>{/foreach}</select><p class="hint">Prix confirmé par le labo avant développement.</p></div>
        <div class="extra"><label for="qty">Combien de films identiques ?</label><div class="qty"><button type="button" data-step="-1" aria-label="Un film de moins" hidden>−</button><input id="qty" name="qty" type="number" inputmode="numeric" min="1" max="20" required value="{$o.qty}"><button type="button" data-step="1" aria-label="Un film de plus" hidden>+</button></div></div></div>
        <p class="aside-link">Déjà développé ? <a href="/30-negatifs-developpes">Numériser ou retirer des négatifs</a></p></div></section>
      <section class="q">{include file='funnel/step.tpl' n=2 t='Type de film' q='Qu’est-il écrit sur la boîte ?'}<div class="q__body" id="q2-b">
        <fieldset><legend class="vh">Type de film</legend><div class="opts opts--v">{foreach $lab.process as $k => $x}<label class="opt"><input type="radio" name="process" value="{$k}"{if $o.process == $k} checked{/if}><span class="thumb thumb--{$k}" aria-hidden="true">{include file='_partials/photo.tpl' ph=$photos.pos alt=''}</span><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{($x[2]*8)|eur}</span></label>{/foreach}</div></fieldset>
        <p class="aside-link">Rien d’écrit ? Gardez Couleur. <a href="/blog/lire-une-boite-de-pellicule">Apprendre à lire une boîte</a></p>
        <details class="more"{if $o.treat != 'standard'} open{/if}><summary>Traitement particulier, pour les experts</summary><div class="extra"><label for="treat">Traitement</label><select id="treat" name="treat">{foreach $lab.treat as $k => $n}<option value="{$k}"{if $o.treat == $k} selected{/if}>{$n}</option>{/foreach}</select></div></details></div></section>
      <section class="q">{include file='funnel/step.tpl' n=3 t='Images' q='Voulez-vous vos images en numérique ?'}<div class="q__body" id="q3-b">
        <fieldset><legend class="vh">Numérisation</legend><div class="opts">{foreach $lab.scan as $k => $x}<label class="opt"><input type="radio" name="scan" value="{$k}"{if $o.scan == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{if $x[2]}+ {($x[2]*8)|eur}{else}0 €{/if}</span></label>{/foreach}</div></fieldset>
        <div class="pair"><div class="extra" data-if="scan=expert"><label for="scanner">Scanner</label><select id="scanner" name="scanner">{foreach $lab.scanner as $k => $n}<option value="{$k}"{if $o.scanner == $k} selected{/if}>{$n}</option>{/foreach}</select><p class="hint">Le labo vérifie qu’il convient à votre format.</p></div>
        <fieldset><legend>Et vos négatifs ?</legend><div class="seg">{foreach $lab.cut as $k => $x}<label><input type="radio" name="cut" value="{$k}"{if $o.cut == $k} checked{/if}><span>{$x[0]}</span></label>{/foreach}</div></fieldset></div><p class="miss" id="nothing" role="alert">{if $nothing}Vous ne recevriez rien. Gardez vos négatifs, ou ajoutez un scan ou des tirages.{/if}</p></div></section>
      <section class="q">{include file='funnel/step.tpl' n=4 t='Tirages' q='Et sur papier ?'}<div class="q__body" id="q4-b">
        <fieldset><legend>Un tirage de chaque photo, prix par film</legend><div class="opts">{foreach $lab.prints as $k => $x}<label class="opt"><input type="radio" name="prints" value="{$k}"{if $o.prints == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">{if $x[2]}+ {($x[2]*8)|eur}{else}0 €{/if}</span></label>{/foreach}</div></fieldset>
        <div class="extra extra--segs" data-if="prints!=aucun">{include file='_partials/finish.tpl' f=$o.finish m=$o.margin}</div></div></section>
      <section class="q">{include file='funnel/step.tpl' n=5 t='Dépôt' q='Comment nous confiez-vous vos films ?'}<div class="q__body" id="q5-b">
        <fieldset><legend class="vh">Dépôt</legend><div class="opts opts--v">{foreach $lab.drop as $k => $x}<label class="opt"><input type="radio" name="drop" value="{$k}"{if $o.drop == $k} checked{/if}>{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[2]}</span></label>{/foreach}</div></fieldset>
        <div class="pair"><div class="extra" data-if="drop=boutique"><label for="shop">Quelle boutique ?</label><select id="shop" name="shop">{foreach $shops as $k => $s}<option value="{$k}" data-h="{$s.address}, {$s.city}. {$s.status}."{if $o.shop == $k} selected{/if}>{$s.name}, {$s.hours}</option>{/foreach}</select><p class="hint" id="shop-h">{$shops[$o.shop].address}, {$shops[$o.shop].city}. {$shops[$o.shop].status}.</p></div>
          <div class="extra"><label for="note">Un mot pour le labo (facultatif)</label><input id="note" name="note" type="text" maxlength="300" value="{$o.note}" placeholder="Film périmé, appareil panoramique…"></div></div>
        <fieldset class="inline"><legend>Pour quand ?</legend><div class="opts">{foreach $lab.speed as $k => $x}<label class="opt"><input type="radio" name="speed" value="{$k}"{if $o.speed == $k} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d"{if $k == 'express'} id="exp-d"{/if}>{if $k == 'express' && $fast}1 h en boutique{else}{$x[1]}{/if}</span><span class="opt__p"{if $k == 'express'} id="exp-p"{/if}>{if $k == 'express'}dès + 8 €{else}0 €{/if}</span></label>{/foreach}</div></fieldset></div></section>
      {include file='funnel/nav.tpl'}
    </div>
    <div class="cfg__side">
      <figure class="stage stage--live">
        <div class="table" id="stage" aria-hidden="true">
          <div class="film">{foreach ['pos','gold1','portra1','14650-2','labo3','instax'] as $k}<span>{include file='_partials/photo.tpl' ph=$photos[$k] alt='' eager=1}</span>{/foreach}</div>
          <div class="screen">{include file='_partials/photo.tpl' ph=$photos.pos alt='' eager=1}</div>
          <div class="pile"><span>{include file='_partials/photo.tpl' ph=$photos.portra1 alt='' eager=1}</span><span>{include file='_partials/photo.tpl' ph=$photos.gold1 alt='' eager=1}</span></div>
        </div>
        <figcaption><strong>Vous recevrez</strong> <span id="get">vos négatifs et vos images</span></figcaption>
      </figure>
      <section class="bill" id="total" aria-labelledby="bill-t"><h2 id="bill-t" class="vh">Prix</h2>
        <dl id="sum">{foreach $lines as $l}<div><dt>{$l[0]}</dt><dd>{$l[1]|eur}</dd></div>{/foreach}</dl>
        <p class="bill__total"><span>Total<small><span id="sum-q">{$o.qty} film{if $o.qty > 1}s{/if}</span><span id="sum-u">, {$unit|eur} par film</span></small></span><strong id="sum-t">{if $o.format == 'autre'}Sur devis{else}{($unit*$o.qty)|eur}{/if}</strong></p>
        <p class="bill__note" id="quote"{if !$quote} hidden{/if}>Une partie du prix reste à confirmer par le labo, avant tout développement.</p>
        <p class="bill__note">Film vierge ? Vous recevez un avoir du montant, moins 3 € de traitement.</p><button class="btn btn--wide" type="submit" id="add">{if $key}Mettre à jour{else}Ajouter au panier{/if}</button></section>
    </div>
    <p class="vh" role="status" id="live"></p>
  </form><script type="application/json" id="rules">{$rules nofilter}</script>
</div>
{/block}
