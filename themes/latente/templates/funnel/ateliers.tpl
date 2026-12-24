{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-cfg{/block}
{block name='content'}
<div class="wrap" data-funnel>
  <header class="cat-head cat-head--list"><div><h1>Réserver un atelier</h1><p>Le mardi soir à Châtelet, en petit groupe. Aucune expérience demandée.</p></div></header>
  <form id="work" class="cfg" method="post" action="/panier/atelier"><input type="hidden" name="token" value="{$token}">
    <div class="cfg__qs">
      <section class="q is-open">{include file='funnel/step.tpl' n=1 t='Atelier' q='Quel atelier vous tente ?'}<div class="q__body" id="q1-b"><fieldset><legend class="vh">Atelier</legend><div class="opts opts--v opts--1">{foreach $types as $k => $x}<label class="opt"><input type="radio" name="type" value="{$k}"{if $type == $k && isset($has[$k])} checked{/if}{if !isset($has[$k])} disabled{/if} data-max="{$x[4]}" data-bring="{$x[5]}">{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[2]}</span><span class="opt__p">{if isset($has[$k])}{$x[3]}, 50 €{else}Prochaine date à venir{/if}</span></label>{/foreach}</div></fieldset></div></section>
      <section class="q">{include file='funnel/step.tpl' n=2 t='Date' q='Quel mardi vous convient ?'}<div class="q__body" id="q2-b"><fieldset><legend class="vh">Date</legend><div class="days">{foreach $dates as $p}<label data-type="{$p.w}"><input type="radio" name="date" value="{$p.id}"{if $sel == $p.id} checked{/if} required><span>{$p.dateText|regex_replace:'/ \d{ldelim}4{rdelim}$/':''}</span></label>{/foreach}<label class="days__gift"><input type="radio" name="date" value="cadeau"><span>Offrir une carte cadeau</span><small>50 €, une place à la date de son choix</small></label></div><p class="miss" id="date-err" role="alert"></p></fieldset>
        {foreach $types as $k => $x}<fieldset data-slots="{$k}"><legend>Horaire</legend><div class="seg">{foreach $x[6] as $s => $n}<label><input type="radio" name="slot" value="{$s}"{if $type == $k && $n@first} checked{/if}><span>{$n}</span></label>{/foreach}</div></fieldset>{/foreach}</div></section>
      <section class="q">{include file='funnel/step.tpl' n=3 t='Places' q='Combien serez-vous ?'}<div class="q__body" id="q3-b"><fieldset><legend class="vh">Nombre de places ou de cartes</legend><div class="seg">{for $n=1 to 4}<label><input type="radio" name="places" value="{$n}"{if $n == 1} checked{/if}><span>{$n}</span></label>{/for}</div></fieldset>
        <fieldset data-if="type=dev"><legend>Et votre film, après la séance ?</legend><div class="opts">{foreach $after as $k => $x}<label class="opt"><input type="radio" name="after" value="{$k}"{if $x@first} checked{/if}><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span></label>{/foreach}</div></fieldset>
        <p class="tip" id="tip"><strong>À apporter :</strong> <span id="bring">{$types.dev[5]}</span>. Groupe de <span id="max">6</span> personnes au plus.</p></div></section>
      {include file='funnel/nav.tpl'}
    </div>
    <div class="cfg__side">
      <div class="stage stage--night">{include file='_partials/photo.tpl' ph=$photos.labo1 eager=1}<div class="ticket"><p class="ticket__d" id="t-date"></p><p class="ticket__n" id="t-name"></p><p id="t-hour"></p><p>{$place}, métro Châtelet</p></div></div>
      <section class="bill" id="total" aria-labelledby="bill-t"><h2 id="bill-t" class="vh">Prix</h2><dl id="sum"></dl><p class="bill__total"><span>Total</span><strong id="sum-t">50 €</strong></p><p class="bill__note" id="dispo">La boutique vous confirme la disponibilité des places.</p><button class="btn btn--wide" type="submit" id="add">Ajouter au panier</button></section>
    </div>
    <p class="vh" role="status" id="live"></p>
  </form>
</div>
{/block}
