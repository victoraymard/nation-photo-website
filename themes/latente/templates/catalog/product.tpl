{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
{$shots = $p.photos|count + $scenes|count + ($p.photos|count == 0)}
<div class="wrap tone-{$p.tone}">
  <nav class="crumbs" aria-label="Fil d’Ariane"><ol>{if $p.group != 30}<li><a href="/shop">Shop</a></li>{/if}<li><a href="/{$p.group}-{$groups[$p.group].slug}">{$groups[$p.group].name}</a></li>{if $groups[$p.group].types|count > 1}<li><a href="/{$p.group}-{$groups[$p.group].slug}?type={$p.cat}">{$p.type}</a></li>{/if}</ol></nav>
  <div class="product">
    <div class="gallery">
      <ul class="gallery__track" aria-label="Images"{if $shots > 1} tabindex="0"{/if}>
        {foreach $p.photos as $x}<li id="vue-{$x@iteration}"><figure>{include file='_partials/photo.tpl' ph=$x eager=$x@first tall=true}{if $x.caption}<figcaption>{$x.caption}</figcaption>{/if}</figure></li>{/foreach}
        {if !$p.photos}<li id="vue-1"><div class="gallery__p">{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}</div></li>{/if}
        {$from = $p.photos|count}{if !$from}{$from = 1}{/if}
        {foreach $scenes as $x}<li id="vue-{$from + $x@iteration}"><figure>{include file='_partials/photo.tpl' ph=$x}{if $x.caption}<figcaption>{$x.caption}</figcaption>{/if}</figure></li>{/foreach}
      </ul>
      {if $shots > 1}<ul class="gallery__nav" aria-label="Choisir une image">
        {foreach $p.photos as $x}<li><a href="#vue-{$x@iteration}" aria-label="Image {$x@iteration}">{include file='_partials/photo.tpl' ph=$x alt=''}</a></li>{/foreach}
        {if !$p.photos}<li><a href="#vue-1" aria-label="Image 1">{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}</a></li>{/if}
        {foreach $scenes as $x}<li><a href="#vue-{$from + $x@iteration}" aria-label="Image {$from + $x@iteration}">{include file='_partials/photo.tpl' ph=$x alt=''}</a></li>{/foreach}
      </ul>{/if}
    </div>
    <div class="product__info">
      <h1>{$p.name}</h1>
      <p class="product__facts">{$p.line}{if $p.traits}<br>{$p.traits}{/if}</p>
      <p class="product__price">{$p.price|eur}{if $p.group == 10 || $p.group == 20 || $p.group == 40} <small>TTC</small>{/if}</p>
      {if $variants}<nav class="variants" aria-label="{$variants.title}"><p>{$variants.title}</p><ul>{foreach $variants.items as $v}<li><a href="{$v.url}"{if $v.id == $p.id} aria-current="page"{/if}>{$v.label}{if $variants.title == 'Format'}<small>{$v.price|eur}</small>{/if}</a></li>{/foreach}</ul></nav>{/if}
      <form class="buy js-add" id="buy" method="post" action="/panier/ajouter"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="id" value="{$p.id}">
        <div class="qty"><label class="vh" for="pq">Quantité</label><button type="button" data-step="-1" aria-label="Diminuer la quantité" hidden>−</button><input id="pq" name="qty" type="number" inputmode="numeric" min="1" max="20" value="1"><button type="button" data-step="1" aria-label="Augmenter la quantité" hidden>+</button></div>
        <button class="btn" type="submit">Ajouter au panier</button></form>
      <ul class="assure">
        {if $p.digital}<li>{include file='_partials/tick.tpl'}<span>À utiliser en ligne ou en boutique</span></li>
        {else}<li>{include file='_partials/tick.tpl'}<span><a href="/content/boutiques">Retrait gratuit en boutique</a>, à Paris ou à Lyon</span></li>
        <li>{include file='_partials/tick.tpl'}<span>Livraison à domicile {$ship|eur} <small>(montant de démonstration)</small></span></li>
        {if $p.group != 30}<li>{include file='_partials/tick.tpl'}<span>Retour sous 14 jours, emballage non ouvert</span></li>{/if}{/if}
        <li>{include file='_partials/tick.tpl'}<span>Boutique notée 4,3 sur 5 par ses clients, <a href="https://www.ekomi.fr/avis-clients-nationphotocom.html" rel="noopener">4 544 avis eKomi</a></span></li>
      </ul>
      {if $dev}<a class="after" href="{$dev}"><strong>Et une fois le film terminé ?</strong><span>Développement et scan dès {if $p.process == 'e6'}24{else}16{/if} €, envoi au labo offert depuis la France.</span></a>{/if}
    </div>
  </div>
  <div class="product__more{if !$with} product__more--one{/if}">
    <section aria-labelledby="de"><h2 id="de">Description</h2><p>{$p.about}</p>
      <dl class="specs">{foreach $p.specs as $k => $v}<div><dt>{$k}</dt><dd>{$v}</dd></div>{/foreach}</dl></section>
    {if $with}<section aria-labelledby="wi"><h2 id="wi">Pour aller avec</h2><ul class="with">{foreach $with as $r}<li class="tone-{$r.tone}">{if $r.photos}{include file='_partials/photo.tpl' ph=$r.photos[0] alt=''}{else}{include file='_partials/illustration.tpl' kind=$r.kind iso=$r.iso}{/if}<div><h3><a href="{$r.url}">{$r.name}</a></h3><p>{$r.line}</p><p class="with__p">{$r.price|eur}</p></div>{include file='_partials/add.tpl' p=$r}</li>{/foreach}</ul></section>{/if}
  </div>
  {if $near}<section aria-labelledby="ne"><div class="head head--row"><h2 id="ne">Dans la même famille</h2><a href="/{$p.group}-{$groups[$p.group].slug}?type={$p.cat}">Tout voir</a></div><div class="grid grid--4">{foreach $near as $r}{include file='_partials/product-miniature.tpl' h='h3' p=$r}{/foreach}</div></section>{/if}
</div>
<div class="buybar" hidden><div class="wrap"><p><span>{$p.name}</span><strong>{$p.price|eur}</strong></p><button class="btn" type="submit" form="buy">Ajouter</button></div></div>
{/block}
