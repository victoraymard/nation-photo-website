# Latente, prototype de boutique et labo argentique

Refonte originale (nom, identité, textes, dessins) construite à partir de l'offre réelle de Nation Photo. Non affilié ; aucune commande ni aucun paiement n'est transmis.

## Lancer

    npm install
    npm run build
    npm start        # http://localhost:8080

Requis : PHP 8.2+ avec intl et mbstring, Node 20+. Smarty 5.5.2 est inclus dans `vendor/`.

## Structure

- `themes/latente/` : gabarits Smarty, SCSS et JS, rangés comme un thème PrestaShop
- `src/Catalog.php` : catalogue ; `src/Lab.php` : règles de prix du labo
- `data/` : références relevées ; `scripts/build-catalog.php` reconstruit `products.json`
- `public/index.php` : contrôleur local, à remplacer par PrestaShop
- `docs/conception.md` : audit, décisions, limites et plan de test
