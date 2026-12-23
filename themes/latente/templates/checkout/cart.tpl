{extends file='layouts/layout-full-width.tpl'}
{block name='content'}
<div class="wrap"><header class="cat-head"><h1>Votre panier</h1></header>
{if !$cart.lines}<div class="empty"><h2>Il est encore vide</h2><p>Un film à développer, ou une pellicule à charger ?</p><p class="row"><a class="btn" href="/developper">Développer un film</a><a class="btn btn--line" href="/10-pellicules">Voir les pellicules</a></p></div>
{else}<div class="cart"><div>
<ul class="lines">{foreach $cart.lines as $l}<li class="line tone-{$l.tone}"><div class="line__art">{include file='_partials/illustration.tpl' kind=$l.kind iso=0}</div>
  <div class="line__info"><h2>{if $l.type == 'lab'}{$l.name}{else}<a href="{$l.p.url}">{$l.name}</a>{/if}</h2>{if $l.type == 'lab'}<ul>{foreach $l.lines as $x}<li>{$x[0]}</li>{/foreach}<li>Négatifs {$l.cut|lower}</li></ul><a href="/developper?modifier={$l.key}">Modifier<span class="vh"> {$l.name}</span></a>{else}<p>{$l.p.detail}</p>{/if}</div>
  <form class="line__form" method="post" action="/panier/modifier"><input type="hidden" name="token" value="{$token}"><input type="hidden" name="key" value="{$l.key}"><label for="q{$l.key}">Quantité<span class="vh"> de {$l.name}</span></label><input id="q{$l.key}" name="qty" type="number" inputmode="numeric" min="1" max="20" value="{$l.qty}"><button class="link" name="action" value="maj">Mettre à jour<span class="vh"> {$l.name}</span></button><button class="link" name="action" value="supprimer">Retirer<span class="vh"> {$l.name}</span></button></form>
  <p class="line__total">{$l.total|eur}</p></li>{/foreach}</ul>
{if $cart.suggestLab}<div class="tip"><h2>Prévoyez déjà la suite</h2><p>Vos films reviendront pleins de photos. Le développement avec scan commence à 16 € par film, quand vous serez prêt.</p><a href="/developper">Composer une pochette</a></div>{/if}
{if $cart.parcels > 1}<div class="tip"><h2>Prévoyez {$cart.parcels} enveloppes</h2><p>L’étiquette prépayée couvre 100 g, soit environ 4 films. Avec {$cart.films} films, séparez votre envoi.</p></div>{/if}
</div>
<aside class="recap" aria-labelledby="rc"><h2 id="rc">Récapitulatif</h2><dl><div><dt>Articles</dt><dd>{$cart.total|eur}</dd></div>{if $cart.films}<div><dt>Envoi de vos films au labo</dt><dd>Offert</dd></div>{/if}<div><dt>Retour</dt><dd>Au choix ensuite</dd></div></dl><p class="recap__total"><span>Sous-total</span><strong>{$cart.total|eur}</strong></p><a class="btn btn--wide" href="/commande">Passer commande</a><p>Sans création de compte. Retrait gratuit en boutique.</p></aside></div>{/if}
</div>
{/block}
