# Nation Photo, maquette de refonte

Première refonte évolutive construite à partir de l'offre et des parcours de Nation Photo. Logo et couleurs repris de Nation Photo pour cette maquette locale. Non officielle ; aucune commande ni aucun paiement n'est transmis.

## Lancer

    npm install
    npm run build
    npm start        # http://localhost:8080

Requis : PHP 8.2+ avec intl et mbstring, Node 20+. Smarty 5.5.2 est inclus dans `vendor/`.

## Structure

- `themes/latente/` : gabarits Smarty, SCSS et JS, rangés comme un thème PrestaShop
- `themes/latente/config/brand.json` : nom, logo et couleurs, le seul fichier à modifier pour la marque
- `themes/latente/templates/funnel/` : les quatre parcours, avec l'en-tête de question et la barre d'action communs
- `src/Catalog.php` : catalogue ; `src/Lab.php` : prix du labo ; `src/Prints.php` : prix des tirages
- `data/` : références relevées ; `scripts/build-catalog.php` reconstruit `products.json`
- `public/index.php` : contrôleur local, à remplacer par PrestaShop
- `src/Shops.php` : horaires et état d'ouverture ; `src/Workshops.php` : ateliers
- `data/photos.json` : photos, auteurs et licences. Pour une photo produit : `themes/latente/assets/photos/{id}-1.jpg` et une entrée ici
- `data/blog.json` : articles de démonstration
- `docs/conception.md` : audit, décisions, limites et plan de test

## Mettre la marque

Déposer le logo dans `themes/latente/assets/`, puis indiquer dans `brand.json` son adresse (`"logo": "/themes/latente/assets/logo.svg"`), le nom et les couleurs. SVG, PNG, JPEG et WebP sont acceptés. Vérifier le contraste du noir sur `accent` : 4,5:1 au minimum.

## Brancher le chat

Le bouton `.js-chat` et le champ `.js-ask` de la FAQ d'accueil ouvrent une aide automatique locale (`_partials/chat.tpl`, bloc « Chat » de `theme.js`). Ses réponses viennent de `data/aide.json`, qui alimente aussi la page Aide : `keys` liste les débuts de mots reconnus, sans accents. « Parler à une personne » donne le téléphone et les boutiques ; une réponse humaine dans le chat demande un prestataire. Pour Crisp, remplacer cette ouverture par l'appel du prestataire, l'autoriser dans la politique CSP et ne le charger qu'après consentement.

## Branches

- `concept-latente` : première proposition, conservée telle quelle
- `refonte-v1` : cette refonte
