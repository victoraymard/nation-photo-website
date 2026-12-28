{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<div class="wrap">
  {if $group != 30}<nav class="crumbs" aria-label="Fil d’Ariane"><ol><li><a href="/shop">Shop</a></li><li{if !$f.type} aria-current="page"{/if}>{if $f.type}<a href="/{$group}-{$g.slug}">{$g.name}</a>{else}{$g.name}{/if}</li>{if $f.type}<li aria-current="page">{$g.types[$f.type]}</li>{/if}</ol></nav>{/if}
  <header class="cat-head cat-head--list"><div><h1>{if $f.type}{$g.types[$f.type]}{else}{$g.name}{/if}</h1>{if !$f.type && $g.intro}<p>{$g.intro}</p>{/if}</div>{if $group == 10}<a class="btn btn--line cat-head__help" href="/parcours-pellicules">M’aider à choisir en 3 questions</a>{/if}</header>
  {if $g.types|count > 1}<nav class="types" aria-label="Types de {$g.name|lower}"><ul>{foreach $facets.types as $t}<li><a href="{$t.url}"{if $t.on} aria-current="page"{/if}>{$t.name}</a></li>{/foreach}</ul></nav>{/if}
  <div class="tools" role="group" aria-label="Filtrer et trier">
    {foreach $facets.pops as $x}{include file='_partials/pop.tpl' label=$x.label value=$x.value options=$x.options}{/foreach}
    {if $facets.active}<a class="tools__clear" href="{$facets.clear}">Effacer</a>{/if}
    <p class="tools__n">{$products|count} article{if $products|count > 1}s{/if}</p>
    {if $products|count > 1}{$by = ''}{foreach $facets.sort as $s}{if $s.on && !$s@first}{$by = $s.name}{/if}{/foreach}{include file='_partials/pop.tpl' label='Trier' value=$by options=$facets.sort end=true}{/if}
  </div>
  {if $products}<div class="grid">{foreach $products as $p}{include file='_partials/product-miniature.tpl'}{/foreach}</div>
  {else}<div class="empty"><h2>Aucun article avec ces critères</h2><p>Retirez un filtre pour retrouver des résultats.</p><a class="btn" href="{$facets.clear}">Effacer les filtres</a></div>{/if}
</div>
{/block}
