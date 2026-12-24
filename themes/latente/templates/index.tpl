{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<section class="promise" aria-labelledby="hero-t"><div class="wrap">
  <div class="promise__text">
    <h1 id="hero-t">Nous développons vos photos comme si c’étaient les nôtres</h1>
    <p><span class="promise__how">Postez vos films ou déposez-les en boutique.<br></span>Dès 8 € par film, 16 € avec les scans.</p>
    <a class="btn" href="/parcours-argentique">Faire développer mes films</a>
  </div>
  {include file='_partials/hero-scene.tpl'}
</div></section>

<section class="rate" aria-label="Avis clients"><div class="wrap">
  <p class="rate__n"><strong>4,3</strong><span>sur 5</span></p>
  <svg viewBox="0 0 128 24" aria-hidden="true"><defs><linearGradient id="rate-g"><stop offset=".86" stop-color="var(--brand)"/><stop offset=".86" stop-color="#5f5f5f"/></linearGradient></defs><path fill="url(#rate-g)" d="M12.0 1.6L14.7 8.9L22.5 9.2L16.4 14.0L18.5 21.5L12.0 17.2L5.5 21.5L7.6 14.0L1.5 9.2L9.3 8.9zM38.0 1.6L40.7 8.9L48.5 9.2L42.4 14.0L44.5 21.5L38.0 17.2L31.5 21.5L33.6 14.0L27.5 9.2L35.3 8.9zM64.0 1.6L66.7 8.9L74.5 9.2L68.4 14.0L70.5 21.5L64.0 17.2L57.5 21.5L59.6 14.0L53.5 9.2L61.3 8.9zM90.0 1.6L92.7 8.9L100.5 9.2L94.4 14.0L96.5 21.5L90.0 17.2L83.5 21.5L85.6 14.0L79.5 9.2L87.3 8.9zM116.0 1.6L118.7 8.9L126.5 9.2L120.4 14.0L122.5 21.5L116.0 17.2L109.5 21.5L111.6 14.0L105.5 9.2L113.3 8.9z"/></svg>
  <p class="rate__t">4 544 avis clients</p>
  <a href="https://www.ekomi.fr/avis-clients-nationphotocom.html" rel="noopener">Les lire<span class="rate__on"> sur eKomi</span></a>
</div></section>

<section class="wrap doors" aria-labelledby="do-t"><h2 id="do-t">Vous venez pour autre chose ?</h2>
  <ul>
    <li><a href="/parcours-pellicules">{include file='_partials/photo.tpl' ph=$photos.films alt=''}<span class="doors__b"><strong>Acheter une pellicule</strong><span>Trois questions pour trouver la bonne</span><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 12h16M13 5l7 7-7 7"/></svg></span></a></li>
    <li><a href="/parcours-tirages">{include file='_partials/photo.tpl' ph=$photos.labo3 alt=''}<span class="doors__b"><strong>Tirer mes photos</strong><span>Du 10×15 au poster, dès 0,60 €</span><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 12h16M13 5l7 7-7 7"/></svg></span></a></li>
    <li><a href="/shop">{include file='_partials/photo.tpl' ph=$photos['21960-1'] alt=''}<span class="doors__b"><strong>Parcourir le shop</strong><span>Appareils, films et matériel</span><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 12h16M13 5l7 7-7 7"/></svg></span></a></li>
  </ul>
</section>

<section class="how" aria-labelledby="how-t"><div class="how__rays" aria-hidden="true"></div><div class="how__in"><div class="wrap">
  <h2 id="how-t">Comment ça marche ?</h2>
  <ol class="how__steps js-order">{foreach [['paper','Vous commandez','Développement, scans, tirages.'],['post','Vous envoyez','Envoi offert en France, ou dépôt en boutique.'],['bottle','Le labo développe','En 4 jours ouvrés, ou 48 h en express.'],['scan','Nous vérifions','Chaque travail, avant qu’il parte.'],['print','Vous recevez','En ligne, chez vous ou en boutique.']] as $x}<li>{include file='_partials/illustration.tpl' kind=$x[0] iso=0}<div><h3>{$x[1]}</h3><p>{$x[2]}</p></div></li>{/foreach}</ol>
  <div class="how__price"><h3>Combien ça coûte ?</h3><dl>{foreach [['Développement','8 €','par film'],['Avec les scans','16 €','par film'],['Tirage 10×15','0,60 €','depuis un fichier']] as $x}<div><dt>{$x[0]}</dt><dd><strong>{$x[1]}</strong> {$x[2]}</dd></div>{/foreach}</dl><a class="how__more" href="/content/tarifs">Voir les tarifs</a><a class="btn" href="/parcours-argentique">Faire développer mes films</a></div>
</div></div></section>

<section class="wrap wall" aria-labelledby="wall-t">
  <div class="wall__text"><h2 id="wall-t">À chaque pellicule son rendu</h2><p>Dites-nous quel appareil vous avez : on vous propose les films qui vont avec.</p><a class="btn" href="/parcours-pellicules">M’aider à choisir</a></div>
  <ul class="wall__prints js-order">{foreach $rendus as $k => $x}<li class="wall__{$k}"><figure><div>{include file='_partials/photo.tpl' ph=$photos[$k]}</div><figcaption><a href="{$x.p.url}">{$x.p.name|regex_replace:'/^Fuji |, lot.*$/':''}</a><span>{$x.t}</span></figcaption></figure></li>{/foreach}</ul>
</section>

{* Offre « première pellicule » masquée : retirer ce commentaire pour la réafficher.
<section class="wrap offer" aria-labelledby="of-t">
  <div><h2 id="of-t">Votre première pellicule, développée gratuitement</h2><p>Achetez un film lors de votre première commande en ligne et créez un compte : vous recevez un code, valable un an, pour son développement et son scan standard.</p></div>
  <a class="btn" href="/parcours-pellicules">Choisir ma pellicule</a>
</section>
*}

<section class="front" aria-labelledby="sh-t">
  <div class="front__sign"><div class="wrap"><h2 id="sh-t">Poussez la porte de nos cinq boutiques</h2><p>{$bar}</p></div></div>
  <div class="front__awning" aria-hidden="true"><i></i></div>
  <div class="wrap">
    <div class="front__row"><ul class="front__shops">{foreach $shops as $k => $s}<li><h3>{$s.name}</h3><p class="front__a">{$s.address}<span class="front__c">,</span><br> {$s.city}</p><p class="front__h">{$s.hours}</p><a href="/content/boutiques#{$k}">Voir la boutique<span class="vh"> {$s.name}</span></a></li>{/foreach}</ul>
    <p class="front__more"><span class="front__hs">De 10 h à 19 h 30, 19 h à Lyon.</span> Ouvert du lundi au samedi. Photos d’identité sans rendez-vous à Nation, Les Halles et Monge. <a href="/content/boutiques">Préparer ma visite</a></p>
    <div class="front__polas" aria-hidden="true">{foreach $shops as $k => $s}<figure class="front__pola"><img src="/themes/latente/assets/photos/boutiques/{$k}.jpg" width="300" height="246" alt="" loading="lazy"><figcaption>{$s.name}</figcaption></figure>{/foreach}</div></div>
  </div>
</section>

<section class="night" aria-labelledby="at-t">
  {include file='_partials/photo.tpl' ph=$photos.labo1}
  <div class="wrap"><div class="night__in">
    <h2 id="at-t">Le mardi soir, on passe à la lumière rouge</h2>
    <p>Développez votre film noir et blanc,<br>ou tirez votre première photo.<br>En petit groupe.</p>
    <p class="night__when">Le mardi à 19 h, à Châtelet</p>
    <a class="btn" href="/parcours-ateliers">Réserver un atelier</a>
  </div></div>
</section>

<section class="wrap talk" aria-labelledby="qu-t">
  <div class="talk__side"><h2 id="qu-t">Posez-nous vos questions, même les bêtes</h2>
    <p>Les suggestions et les déclarations d’amour sont aussi bienvenues.</p></div>
  <div class="talk__log js-order">
    <h3>Je poste mes films comment, sans les abîmer ?</h3>
    <div class="talk__a"><p>Dans une enveloppe à bulles, 4 films au maximum. L’étiquette s’affiche à la fin de la commande.</p></div>
    <h3 class="talk__more">C’est quoi, tous ces chiffres sur la boîte ?</h3>
    <div class="talk__a talk__more"><p>Le format, la sensibilité et le nombre de poses. Par exemple, 135-&#8288;36 et ISO 400 : un film 35 mm, assez sensible pour l’intérieur, 36 photos.</p></div>
    <form class="talk__ask js-ask" action="/content/aide">
      <label for="talk-q">À vous : quelle est votre question ?</label>
      <div class="talk__field"><input id="talk-q" type="text" maxlength="200" autocomplete="off" required placeholder="Écrivez-la ici"><button type="submit" aria-label="Poser ma question"><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 20V4M5 11l7-7 7 7"/></svg></button></div>
    </form>
  </div>
</section>
{/block}
