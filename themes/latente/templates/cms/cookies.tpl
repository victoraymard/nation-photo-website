{extends file='layouts/layout-full-width.tpl'}
{block name='content'}<div class="wrap prose"><header class="cat-head"><h1>Cookies</h1><p>Votre choix est gardé six mois. Vous pouvez le changer ici à tout moment.</p></header>
<form method="post" action="/cookies"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="back" value="/content/cookies"><fieldset class="ck"><legend class="vh">Cookies autorisés</legend>
<div><input type="checkbox" id="c0" checked disabled><label for="c0">Nécessaires<small>Panier, connexion et mémoire de votre choix. Toujours actifs.</small></label></div>
<div><input type="checkbox" id="c1" name="audience" value="1"{if $consent.audience} checked{/if}><label for="c1">Mesure d’audience<small>Savoir quelles pages servent, pour les améliorer.</small></label></div>
<div><input type="checkbox" id="c2" name="social" value="1"{if $consent.social} checked{/if}><label for="c2">Publicité et réseaux sociaux<small>Vidéos, publications intégrées et publicités.</small></label></div></fieldset>
<p class="ck__a"><button class="btn" name="choix" value="perso">Enregistrer mes choix</button><button class="btn btn--line" name="choix" value="refuser">Tout refuser</button></p></form>
<p class="source">Dans cette maquette, aucun outil de mesure ou de publicité n’est installé, quel que soit votre choix.</p></div>{/block}
