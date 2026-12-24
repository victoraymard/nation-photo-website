<footer class="site-footer">
  <div class="wrap site-footer__grid">
    <nav aria-label="Le labo"><h2>Le labo</h2><ul><li><a href="/parcours-argentique">Développer mes films</a></li><li><a href="/parcours-tirages">Tirer mes photos</a></li><li><a href="/30-negatifs-developpes">Scanner mes négatifs</a></li><li><a href="/content/tarifs">Tarifs</a></li></ul></nav>
    <nav aria-label="Le shop"><h2>Le shop</h2><ul>{foreach $menu as $id => $g}<li><a href="/{$id}-{$g.slug}">{$g.name}</a></li>{/foreach}</ul></nav>
    <nav aria-label="Nation Photo"><h2>{$brand.name}</h2><ul><li><a href="/content/boutiques">Nos cinq boutiques</a></li><li><a href="/parcours-ateliers">Ateliers</a></li><li><a href="/content/a-propos">Qui sommes-nous ?</a></li><li><a href="/blog">Blog</a></li></ul></nav>
    <div class="site-footer__help"><h2>Besoin d’aide ?</h2><a class="site-footer__tel" href="tel:{$contact.tel}">{$contact.phone}</a><p>Du lundi au samedi, dès 10 h</p><ul><li><button type="button" class="js-chat-open" aria-controls="chat" hidden>Poser une question</button></li><li><a href="/content/aide">Questions fréquentes</a></li><li><a href="/connexion">Mon compte</a></li></ul></div>
  </div>
  <div class="wrap site-footer__top">{include file='_partials/newsletter.tpl'}<div><h2 id="suivez">Suivez-nous</h2>{include file='_partials/socials.tpl'}</div></div>
  <div class="wrap site-footer__pay"><h2>Paiement sécurisé</h2>{include file='_partials/pay.tpl'}</div>
  <div class="wrap site-footer__end">
    <a href="/">{if $brand.logo}<img src="{$brand.logo}" alt="{$brand.name}, accueil" width="181" height="86">{else}{$brand.name}{/if}</a>
    <ul class="site-footer__legal"><li><a href="https://www.nationphoto.com/fr/content/2-mentions-legales" rel="noopener">Mentions légales</a></li><li><a href="https://www.nationphoto.com/fr/content/3-conditions-utilisation" rel="noopener">Conditions d’utilisation</a></li><li><a href="/content/cookies">Cookies</a></li><li><a href="/content/credits">Crédits photo</a></li></ul>
    <p>Maquette non officielle, aucune commande n’est transmise. <a href="/content/prototype">Sources et limites</a></p>
  </div>
</footer>
