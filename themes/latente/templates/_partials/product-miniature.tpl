<article class="card tone-{$p.tone}">
  <div class="card__art{if $p.photos} card__art--photo{/if}">{if $p.photos}{include file='_partials/photo.tpl' ph=$p.photos[0] alt=''}{else}{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}{/if}</div>
  <div class="card__body">
    <{$h|default:'h2'} class="card__name"><a href="{$p.url}">{$p.name}</a></{$h|default:'h2'}>
    <p class="card__meta">{if $p.date}<time datetime="{$p.date}">{$p.dateText}</time>, {/if}{$p.line}{if $p.traits}<br>{$p.traits}{/if}</p>
    <div class="card__foot"><p class="card__price">{$p.price|eur}</p>{if $p.group != 50}{include file='_partials/add.tpl'}{/if}</div>
  </div>
</article>
