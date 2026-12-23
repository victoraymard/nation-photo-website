{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<div class="wrap">
  <nav class="crumbs" aria-label="Fil d’Ariane"><ol><li><a href="/{$p.group}-{$groups[$p.group].slug}">{$groups[$p.group].name}</a></li><li><a href="/{$p.group}-{$groups[$p.group].slug}?type={$p.cat}">{$p.type}</a></li></ol></nav>
  <div class="product tone-{$p.tone}">
    <div class="product__art">{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}</div>
    <div class="product__info">
      <h1>{$p.name}</h1><p class="product__price">{$p.price|eur}</p><p class="product__about">{$p.about}</p>
      <dl class="specs"><div><dt>Type</dt><dd>{$p.type}</dd></div>{if $p.processName}<div><dt>Développement</dt><dd>{$p.processName}</dd></div>{/if}{if $p.iso}<div><dt>Sensibilité</dt><dd>{$p.iso} ISO</dd></div>{/if}{if $p.date}<div><dt>Date</dt><dd>{$p.dateText}</dd></div>{/if}<div><dt>Détail</dt><dd>{$p.detail}</dd></div></dl>
      <form class="buy" method="post" action="/panier/ajouter"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="id" value="{$p.id}"><div><label for="pq">Quantité</label><input id="pq" name="qty" type="number" inputmode="numeric" min="1" max="20" value="1"></div><button class="btn" type="submit">Ajouter au panier</button></form>
      {if $dev}<p class="next">Et après la dernière photo ? <a href="{$dev}">Développement et scan de ce film dès {if $p.process == 'e6'}24{else}16{/if} €</a></p>{/if}
      <p class="source">{if $p.id > 90000}Prix de la grille Nation Photo{else}Référence réelle n° {$p.id} chez Nation Photo{/if}, prix relevé le {$checked}. <a href="{$p.source}" rel="noopener">Voir la page d’origine et la disponibilité</a></p>
    </div>
  </div>
  {if $related}<section aria-labelledby="rel"><div class="head"><h2 id="rel">Dans la même famille</h2></div><div class="grid">{foreach $related as $p}{include file='_partials/product-miniature.tpl' h='h3'}{/foreach}</div></section>{/if}
</div>
{/block}
