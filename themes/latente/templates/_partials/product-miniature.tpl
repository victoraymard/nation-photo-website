<article class="card tone-{$p.tone}">
  <div class="card__art">{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}</div>
  <div class="card__body">
    <{$h|default:'h2'} class="card__name"><a href="{$p.url}">{$p.name}</a></{$h|default:'h2'}>
    <p class="card__meta">{if $p.date}<time datetime="{$p.date}">{$p.dateText}</time>, {/if}{if $p.processName}{$p.processName}, {/if}{$p.detail}</p>
    <p class="card__price">{$p.price|eur}</p>
  </div>
</article>
