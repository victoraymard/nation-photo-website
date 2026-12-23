{extends file='layouts/layout-full-width.tpl'}
{block name='body_class'}page-index{/block}
{block name='content'}
<section class="hero" aria-labelledby="hero-t">
  <div class="wrap">
    <div class="hero__text"><h1 id="hero-t">Vos photos existent déjà. Il reste à les faire apparaître.</h1>
    <p>Qu’avez-vous entre les mains ? Choisissez, on vous guide jusqu’à l’enveloppe. Développement à partir de 8 €, envoi prépayé depuis la France.</p></div>
    <ul class="table-lum">
      {foreach $formats as $k => $x}<li class="tone-{$x[2]}"><a href="/developper?format={$k}">{include file='_partials/illustration.tpl' kind=$x[1] iso=0}<strong>{$x[0]}</strong><span>{$x[3]}</span></a></li>{/foreach}
      <li class="tone-sky"><a href="/30-tirages-services?type=numerisation">{include file='_partials/illustration.tpl' kind='scan'}<strong>Négatifs déjà développés</strong><span>Des bandes à numériser</span></a></li>
    </ul>
  </div>
</section>

<section class="wrap reveal" aria-labelledby="rev-t">
  <div class="reveal__frame"><div class="reveal__pos">{include file='_partials/scene.tpl'}</div><div class="reveal__neg">{include file='_partials/scene.tpl'}</div><span class="reveal__bar"></span></div>
  <div class="reveal__text"><h2 id="rev-t">Du négatif à l’image</h2>
    <p>Sur le film, le ciel est sombre et les ombres sont claires. Le labo développe, scanne et corrige, vous recevez des images prêtes à regarder.</p>
    <label for="rev">Faites glisser pour révéler l’image</label><input id="rev" type="range" min="0" max="100" value="46" aria-valuetext="46 % révélé"></div>
</section>

<section class="wrap" aria-labelledby="form-t">
  <div class="head"><h2 id="form-t">Trois pochettes pour démarrer</h2><p>Prix pour une pellicule 35 mm couleur. Vous pourrez tout changer ensuite.</p></div>
  <ul class="packs">
    <li class="pack"><h3>Voir</h3><p class="pack__price">16 €</p><p>Pour découvrir ce qu’il y a sur le film et l’envoyer à vos amis.</p><ul><li>Développement</li><li>Scan standard</li></ul><a class="btn btn--line" href="/developper?format=135&amp;scan=standard">Choisir Voir</a></li>
    <li class="pack pack--mid"><h3>Garder</h3><p class="pack__price">32 €</p><p>Pour remplir un album sans repasser par un écran.</p><ul><li>Développement</li><li>Scan standard</li><li>Toutes les vues en 10×15</li></ul><a class="btn" href="/developper?format=135&amp;scan=standard&amp;prints=10x15">Choisir Garder</a></li>
    <li class="pack"><h3>Travailler</h3><p class="pack__price">24 €</p><p>Pour retoucher, recadrer et imprimer plus grand vous-même.</p><ul><li>Développement</li><li>Scan HD</li></ul><a class="btn btn--line" href="/developper?format=135&amp;scan=hd">Choisir Travailler</a></li>
  </ul>
</section>

<section class="light" aria-labelledby="light-t"><div class="wrap">
  <div class="head"><h2 id="light-t">La lumière choisit la pellicule</h2><p>Plus le chiffre est grand, moins il faut de lumière, et plus le grain se voit.</p></div>
  <ol class="scale" tabindex="0" aria-label="Pellicules 35 mm et 120, de la moins à la plus sensible">
    {foreach $scale as $p}<li class="tone-{$p.tone}">{include file='_partials/illustration.tpl' kind=$p.kind iso=$p.iso}<a href="{$p.url}">{$p.name}</a><span>{$p.price|eur}</span></li>{/foreach}
  </ol>
  <ul class="light__links"><li><a href="/10-pellicules?iso=bas"><strong>Plein soleil</strong>moins de 200 ISO</a></li><li><a href="/10-pellicules?iso=moyen"><strong>Un peu de tout</strong>200 à 400 ISO</a></li><li><a href="/10-pellicules?iso=haut"><strong>Intérieur et soir</strong>plus de 400 ISO</a></li></ul>
</div></section>

<section class="wrap" aria-labelledby="cam-t">
  <div class="head head--row"><h2 id="cam-t">Pas encore d’appareil ?</h2><a href="/20-appareils">Tous les appareils</a></div>
  <div class="grid">{foreach $cameras as $p}{include file='_partials/product-miniature.tpl' h='h3'}{/foreach}</div>
</section>

<section class="wrap duo">
  <div><h2>Apprendre dans les bacs</h2><p>Deux heures pour tirer votre première photo, ou deux heures et demie pour développer un film noir et blanc.</p>
    <ul class="dates">{foreach $workshops as $p}<li><a href="{$p.url}"><time datetime="{$p.date}">{$p.dateText}</time><strong>{$p.name}</strong><span>{$p.price|eur}</span></a></li>{/foreach}</ul>
    <a href="/30-tirages-services?type=ateliers">Toutes les dates</a></div>
  <div class="duo__shops"><h2>Déposer sans rien envoyer</h2><p>Quatre adresses à Paris, une à Lyon. Le retrait y est gratuit.</p><a class="btn btn--light" href="/content/boutiques">Voir les boutiques</a></div>
</section>
{/block}
