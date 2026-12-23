{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<div class="wrap">
  <header class="cat-head"><h1>{if $f.type}{$g.types[$f.type]}{else}{$g.name}{/if}</h1><p>{$g.intro}</p></header>
  <nav class="types" aria-label="Types de {$g.name|lower}"><ul><li><a href="/{$group}-{$g.slug}"{if !$f.type} aria-current="page"{/if}>Tout</a></li>{foreach $g.types as $k => $n}<li><a href="/{$group}-{$g.slug}?type={$k}"{if $f.type == $k} aria-current="page"{/if}>{$n}</a></li>{/foreach}</ul></nav>
  <form class="filters" action="/{$group}-{$g.slug}" aria-label="Filtrer et trier">
    {if $f.type}<input type="hidden" name="type" value="{$f.type}">{/if}
    {if $group == 10}<div><label for="fp">Rendu</label><select id="fp" name="process"><option value="">Tous</option>{foreach $processes as $k => $n}<option value="{$k}"{if $f.process == $k} selected{/if}>{$n}</option>{/foreach}</select></div>
    <div><label for="fi">Lumière</label><select id="fi" name="iso"><option value="">Toutes</option><option value="bas"{if $f.iso == 'bas'} selected{/if}>Plein soleil, moins de 200 ISO</option><option value="moyen"{if $f.iso == 'moyen'} selected{/if}>Polyvalent, 200 à 400 ISO</option><option value="haut"{if $f.iso == 'haut'} selected{/if}>Intérieur et soir, plus de 400 ISO</option></select></div>{/if}
    <div><label for="ft">Trier par</label><select id="ft" name="sort"><option value="">Notre sélection</option><option value="prix"{if $f.sort == 'prix'} selected{/if}>Prix croissant</option><option value="prix-desc"{if $f.sort == 'prix-desc'} selected{/if}>Prix décroissant</option></select></div>
    <button class="btn btn--line" type="submit">Appliquer</button>
    <p class="filters__n">{$products|count} référence{if $products|count > 1}s{/if}</p>
  </form>
  {if $products}<div class="grid">{foreach $products as $p}{include file='_partials/product-miniature.tpl'}{/foreach}</div>
  {else}<div class="empty"><h2>Aucune référence avec ces critères</h2><p>Élargissez la lumière ou le rendu pour retrouver des résultats.</p><a class="btn" href="/{$group}-{$g.slug}">Effacer les filtres</a></div>{/if}
</div>
{/block}
