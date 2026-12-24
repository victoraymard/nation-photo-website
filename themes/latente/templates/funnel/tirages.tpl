{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-cfg{/block}
{block name='content'}
<div class="wrap" data-funnel{if $key} data-free{/if}>
  <header class="cat-head cat-head--list"><div><h1>Tirer mes photos</h1><p>Du 10×15 à glisser dans l’album au poster à encadrer, dès 0,60 €.</p></div><a class="btn btn--line" href="/30-negatifs-developpes?type=retirages">Tirer depuis des négatifs</a></header>
  <form id="prints" class="cfg" method="post" action="/panier/tirage" data-kept="{$o.photos}"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="key" value="{$key}"><input type="hidden" name="photos" value="{$o.photos}">
    <div class="cfg__qs">
      <section class="q is-open">{include file='funnel/step.tpl' n=1 t='Tirage' q='Quel tirage voulez-vous ?'}<div class="q__body" id="q1-b"><fieldset><legend class="vh">Type de tirage</legend><div class="opts opts--v">{$demo = ['classique'=>'pos','fineart'=>'labo3','poster'=>'portra1','calendrier'=>'gold1']}{foreach $types as $k => $x}<label class="opt"><input type="radio" name="type" value="{$k}"{if $start == $k || (!isset($types[$start]) && $x@first)} checked{/if}><span class="thumb thumb--{$k}" aria-hidden="true">{if $k == 'pelemele'}{foreach ['pos','gold1','portra1','14650-2'] as $i}{include file='_partials/photo.tpl' ph=$photos[$i] alt=''}{/foreach}{else}{$i = $demo[$k]}{include file='_partials/photo.tpl' ph=$photos[$i] alt=''}{/if}</span><span class="opt__t">{$x[0]}</span><span class="opt__d">{$x[1]}</span><span class="opt__p">dès {$from[$k]|eur}</span></label>{/foreach}</div></fieldset></div></section>
      <section class="q">{include file='funnel/step.tpl' n=2 t='Format' q='Quel format ?'}<div class="q__body" id="q2-b">{foreach $formats as $k => $list}<fieldset data-type="{$k}"><legend class="vh">{$types[$k][0]}, en centimètres</legend><div class="sizes">{foreach $list as $f => $p}{$d = $f|split:'x'}<label><input type="radio" name="format" value="{$k}:{$f}" data-price="{$p}" data-w="{$d[0]}" data-h="{$d[1]}"{if ($o.format && $o.type == $k && $o.format == $f) || (!$o.format && $k == 'classique' && $f == '10x15')} checked{/if}><i style="--w:{$d[1]};--h:{$d[0]}" aria-hidden="true"></i><span>{$d[0]}×{$d[1]}</span><b>{$p|eur}</b></label>{/foreach}</div></fieldset>{/foreach}<p class="hint">Dimensions en centimètres, prix par tirage.</p></div></section>
      <section class="q">{include file='funnel/step.tpl' n=3 t='Finition' q='Quelle finition ?'}<div class="q__body" id="q3-b"><p id="paper" hidden></p><div class="extra extra--segs">{include file='_partials/finish.tpl' f=$o.finish m=$o.margin}</div></div></section>
      <section class="q">{include file='funnel/step.tpl' n=4 t='Photos' q='Quelles photos tirer ?'}<div class="q__body" id="q4-b"><div class="drop"><label for="files">Choisir des photos<span>JPEG, PNG ou WebP. Elles restent sur votre appareil.</span></label><input id="files" type="file" accept="image/jpeg,image/png,image/webp" multiple></div>{if $o.photos}<p class="hint" id="kept">{if $o.photos > 1}Votre choix de {$o.photos} photos est gardé{else}Votre choix d’une photo est gardé{/if}, sans aperçu. Choisissez d’autres photos pour le remplacer.</p>{/if}<p class="err" id="file-err" role="alert"></p><ul class="thumbs" id="thumbs" aria-label="Photos choisies" hidden></ul>
        <div class="extra" id="copies"><label for="pqty">Exemplaires</label><input id="pqty" name="qty" type="number" inputmode="numeric" min="1" max="500" value="{$o.qty}"></div></div></section>
      {include file='funnel/nav.tpl'}
    </div>
    <div class="cfg__side">
      <figure class="stage stage--live">
        <div class="table table--print" id="stage" aria-hidden="true"><div class="sheet"><div class="sheet__in">{foreach ['pos','gold1','portra1','14650-2'] as $k}{include file='_partials/photo.tpl' ph=$photos[$k] alt='' eager=1}{/foreach}</div></div></div>
        <figcaption><span id="get">Votre tirage</span><button class="link js-only" type="button" data-pick>Essayer avec ma photo</button></figcaption>
      </figure>
      <section class="bill" id="total" aria-labelledby="bill-t"><h2 id="bill-t" class="vh">Prix</h2><dl id="sum"></dl><p class="bill__total"><span>Total</span><strong id="sum-t"></strong></p><p class="bill__note" id="deal">Prix dégressif : − 10 % au-delà de 30 tirages, − 20 % au-delà de 60, − 30 % au-delà de 100.</p><button class="btn btn--wide" type="submit" id="add">{if $key}Mettre à jour{else}Ajouter au panier{/if}</button></section>
    </div>
    <p class="vh" role="status" id="live"></p>
  </form>
</div>
{/block}
