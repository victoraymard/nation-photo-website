<footer class="site-footer">
  <div class="wrap site-footer__grid">
    <div><p class="site-footer__brand">Latente</p><p>L’image latente, c’est la photo déjà inscrite sur le film, que personne n’a encore vue.</p></div>
    <nav aria-label="Boutique"><h2>Boutique</h2><ul>{foreach $groups as $id => $g}<li><a href="/{$id}-{$g.slug}">{$g.name}</a></li>{/foreach}</ul></nav>
    <nav aria-label="Labo"><h2>Labo</h2><ul><li><a href="/developper">Développer un film</a></li><li><a href="/content/tarifs">Tarifs</a></li><li><a href="/content/boutiques">Boutiques</a></li><li><a href="/content/aide">Aide</a></li></ul></nav>
    <div class="site-footer__note"><h2>Prototype</h2><p>Marque fictive. Les références, prix et adresses viennent du site de Nation Photo, relevés le {$checked}. Aucune commande n’est transmise.</p><a href="/content/prototype">Sources et choix de conception</a></div>
  </div>
</footer>
