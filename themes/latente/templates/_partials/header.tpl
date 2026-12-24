<header class="site-header{if $finding} is-finding{/if}">
  <div class="wrap site-header__row">
    {include file='_partials/logo.tpl'}
    <nav id="nav" class="nav" aria-label="Navigation principale"><ul>
      {foreach ['dev'=>['/parcours-argentique','Développement'],'tirages'=>['/parcours-tirages','Tirages'],'films'=>['/parcours-pellicules','Pellicules'],'shop'=>['/shop','Shop'],'ateliers'=>['/parcours-ateliers','Ateliers'],'tarifs'=>['/content/tarifs','Tarifs']] as $k => $l}<li><a href="{$l[0]}"{if $nav == $k} aria-current="{if $path == $l[0]}page{else}true{/if}"{/if}>{$l[1]}</a></li>{/foreach}<li class="nav__chat"><button type="button" class="js-chat-open" aria-controls="chat" hidden>Poser une question</button></li>
    </ul></nav>
    <div class="finder" id="finder"{if !$finding} hidden{/if}>{include file='_partials/search.tpl'}<div class="finder__out" id="finder-out">{include file='_partials/search-results.tpl'}</div></div>
    <button class="ico-link finder-btn js-find" type="submit" form="search" aria-label="Rechercher" aria-controls="finder" aria-expanded="{if $finding}true{else}false{/if}"><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><g class="finder-btn__o"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m15.5 15.5 5 5"/></g><path class="finder-btn__x" d="m5 5 14 14M19 5 5 19"/></svg></button>
    <button class="ico-link chat-link js-chat-open" type="button" aria-controls="chat" aria-label="Poser une question" hidden><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 4h16v12h-9l-5 4v-4H4z"/></svg></button>
    <a class="ico-link" href="/connexion"{if $path == '/connexion'} aria-current="page"{/if} aria-label="Mon compte, se connecter"><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="8" r="4"/><path d="M4 20.5c0-9 16-9 16 0"/></svg></a>
    {include file='_partials/cart-link.tpl'}
    <button class="menu-btn" type="button" aria-expanded="false" aria-controls="nav">Menu</button>
  </div>
</header>
<div class="bar" role="region" aria-label="Horaires des boutiques"><a href="/content/boutiques"><span class="wrap"><svg class="ico" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="8.5"/><path d="M12 7v5l3.5 2"/></svg><span>{$bar}</span><u>Horaires et adresses</u></span></a></div>
