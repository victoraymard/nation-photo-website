<ul class="sure">
  {if $cart.physical}<li><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M2 6h12v11H2zM14 10h4l4 4v3h-8"/><circle cx="7" cy="18" r="2"/><circle cx="18" cy="18" r="2"/></svg><div><strong>Livraison suivie</strong><p>24 à 48 h après l’expédition{if $cart.post}, une fois le travail du labo terminé{/if}.</p></div></li>{/if}
  <li><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M5 11h14v10H5zM8 11V7a4 4 0 0 1 8 0v4"/></svg><div><strong>Paiement sécurisé</strong>{include file='_partials/pay.tpl'}</div></li>
</ul>
<p class="sure__note">{if $cart.physical}Délai et moyens de paiement{else}Moyens de paiement{/if} à confirmer.</p>
