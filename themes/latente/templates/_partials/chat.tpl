{include file='_partials/chat-button.tpl'}
<dialog class="chat" id="chat" aria-labelledby="chat-t">
  <span class="chat__ico" aria-hidden="true"><svg class="ico" viewBox="0 0 24 24"><path d="M4 4h16v12h-9l-5 4v-4H4z"/></svg></span>
  <div class="chat__head"><h2 id="chat-t">Une question ?</h2><button type="button" class="chat__close" aria-label="Fermer le chat"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="m5 5 14 14M19 5 5 19"/></svg></button></div>
  <p class="chat__note">Réponses automatiques tirées de notre aide. Démonstration : rien n’est envoyé.</p>
  <div class="chat__log" role="log" aria-label="Conversation" tabindex="0"><p class="msg">Bonjour. Dites-moi ce qui vous bloque, ou choisissez un sujet.</p></div>
  <ul class="chat__quick" aria-label="Sujets fréquents"><li><button type="button">Quel film ai-je ?</button></li><li><button type="button">Combien de temps ?</button></li><li><button type="button">Comment envoyer ?</button></li><li><button type="button">Film vierge</button></li><li><button type="button" class="is-human">Parler à une personne</button></li></ul>
  <form class="chat__form"><label class="vh" for="chat-i">Votre message</label><input id="chat-i" type="text" maxlength="200" autocomplete="off" placeholder="Écrivez votre question"><button class="btn" type="submit">Envoyer</button></form>
  <script type="application/json" id="aide-data">{$aideJson nofilter}</script>
  <template id="chat-human"><p class="msg">Une personne de l’équipe vous répond au téléphone, aux heures d’ouverture des boutiques.<a href="tel:{$contact.tel}">Appeler le {$contact.phone}</a><span class="state{if $contact.open} state--on{/if}">{$contact.status}</span><a href="/content/boutiques">Passer en boutique</a></p></template>
</dialog>
