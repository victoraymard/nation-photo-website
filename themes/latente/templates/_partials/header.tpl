<header class="site-header">
  <div class="wrap site-header__row">
    <a class="logo" href="/" aria-label="Latente, accueil"><svg viewBox="0 0 36 28" aria-hidden="true"><rect x="1.5" y="1.5" width="33" height="25" rx="4" fill="none" stroke="currentColor" stroke-width="3"/><path d="M8 20 28 8v12z" fill="var(--red)"/></svg><span>Latente</span></a>
    <button class="menu-btn" type="button" aria-expanded="false" aria-controls="nav">Menu</button>
    <nav id="nav" class="nav" aria-label="Navigation principale">
      <ul>
        <li><a href="/developper"{if $path == '/developper'} aria-current="page"{/if}>Développer</a></li>
        {foreach $groups as $id => $g}<li><a href="/{$id}-{$g.slug}"{if $group == $id} aria-current="{if $path == "/`$id`-`$g.slug`"}page{else}true{/if}"{/if}>{$g.name}</a></li>{/foreach}
      </ul>
    </nav>
    <form class="search" action="/recherche" role="search"><label class="vh" for="s">Rechercher une référence</label><input id="s" name="s" type="search" placeholder="HP5, 120, pile…" value="{$q}"><button type="submit" aria-label="Rechercher"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m15.5 15.5 5 5"/></svg></button></form>
    <a class="cart-link" href="/panier"{if $path == '/panier'} aria-current="page"{/if}>Panier <span class="cart-link__n">{$cart.count}<span class="vh"> article{if $cart.count > 1}s{/if}</span></span></a>
  </div>
</header>
