{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<div class="wrap"><header class="cat-head"><h1>Votre panier</h1></header>
{if !$cart.lines}<div class="empty"><h2>Il est encore vide</h2><p>Un film à développer, ou une pellicule à charger ?</p><p class="row"><a class="btn" href="/parcours-argentique">Faire développer mes films</a><a class="btn btn--line" href="/10-pellicules">Acheter une pellicule</a></p></div>
{else}<div class="cart"><div>
<ul class="lines">{foreach $cart.lines as $l}<li class="line tone-{$l.tone}"><div class="line__art">{include file='_partials/illustration.tpl' kind=$l.kind iso=0}</div>
  <div class="line__info"><h2>{if $l.url}<a href="{$l.url}">{$l.name}</a>{else}{$l.name}{/if}</h2><ul>{foreach $l.details as $x}<li>{$x}</li>{/foreach}</ul>{if $l.edit}<a href="{$l.edit}">Modifier<span class="vh"> {$l.name}</span></a>{/if}</div>
  <form class="line__form" method="post" action="/panier/modifier"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="key" value="{$l.key}"><label for="q{$l.key}">Quantité<span class="vh"> de {$l.name}</span></label><input id="q{$l.key}" name="qty" type="number" inputmode="numeric" min="1" max="{$l.max}" value="{$l.qty}"><button class="link" name="action" value="maj">Mettre à jour<span class="vh"> {$l.name}</span></button><button class="link" name="action" value="supprimer">Retirer<span class="vh"> {$l.name}</span></button></form>
  <p class="line__total">{if $l.quote && !$l.total}Sur devis{else}{$l.total|eur}{/if}</p></li>{/foreach}</ul>
{if $cart.suggestLab}<div class="tip"><h2>Prévoyez déjà la suite</h2><p>Vos films reviendront pleins de photos. Le développement avec scan commence à 16 € par film, quand vous serez prêt.</p><a href="/parcours-argentique">Composer une pochette</a></div>{/if}
{if $cart.quote}<div class="tip"><h2>Un prix reste à confirmer</h2><p>Votre format ou votre traitement n’a pas de tarif public. Le labo vous écrit avant de développer, et rien ne démarre sans votre accord.</p></div>{/if}
{if $cart.parcels > 1}<div class="tip"><h2>Prévoyez {$cart.parcels} enveloppes</h2><p>L’étiquette prépayée couvre 100 g, soit environ 4 films. Avec {$cart.post} films, séparez votre envoi.</p></div>{/if}
</div>
<aside class="recap" aria-labelledby="rc"><h2 id="rc">Récapitulatif</h2><dl><div><dt>Articles</dt><dd>{$cart.total|eur}</dd></div>{if $cart.post}<div><dt>Envoi de vos films au labo</dt><dd>Offert</dd></div>{/if}{if $cart.physical}<div><dt>Retour</dt><dd>Au choix ensuite</dd></div>{/if}</dl><p class="recap__total"><span>Sous-total</span><strong>{$cart.total|eur}</strong></p><a class="btn btn--wide" href="/commande">Passer commande</a><p class="recap__note">Sans création de compte. Retrait gratuit en boutique.</p>{include file='_partials/sure.tpl'}</aside></div>{/if}
</div>
{/block}
