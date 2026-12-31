# Nation Photo, maquette de refonte

Maquette fonctionnelle d'une refonte du site de Nation Photo, boutique et laboratoire de photo argentique.

> Projet non officiel. Aucune commande, aucun paiement et aucune donnée personnelle ne sont transmis.

## But du projet

Le site doit servir deux publics à la fois : des personnes qui retrouvent un appareil jetable dans un tiroir, et des photographes qui savent quel scanner ils veulent. La refonte cherche à :

- **orienter vite** : développer un film, tirer des photos, acheter une pellicule ou réserver un atelier, chacun par un parcours de trois à cinq questions ;
- **montrer le prix tout de suite** et le recalculer à chaque choix, sans supplément découvert au panier ;
- **rester simple sans brider les habitués** : les réglages experts existent, facultatifs et déjà réglés sur Standard ;
- **être accessible**, avec WCAG 2.2 AA comme cible ;
- **pouvoir rejoindre PrestaShop**, que le site actuel utilise, sans repartir de zéro.

La maquette sert à tester ces idées avec de vrais utilisateurs. L'audit, les décisions et le plan de test sont dans [docs/conception.md](docs/conception.md).

## Lancer

Requis : PHP 8.2+ avec `calendar`, `intl` et `mbstring`, Node 20+. Smarty est inclus dans `vendor/`.

```bash
npm install
npm run build
npm start
```

Le site répond sur <http://localhost:8080>. Pendant le développement, `npm run watch` recompile le CSS à chaque modification.

## Choix techniques

| Choix | Pourquoi | Contrepartie |
| --- | --- | --- |
| **Gabarits Smarty, rangés comme un thème PrestaShop** | C'est le moteur du site actuel : les gabarits pourront être repris | Les variables restent à relier aux contrôleurs et modules PrestaShop |
| **Un contrôleur PHP unique, sans framework** | Il remplace PrestaShop en local et se lit d'une traite | Il est provisoire et ne doit pas partir en production |
| **Données en JSON, panier en session (Redis en ligne)** | Ni base de données ni installation | Pas de stock, de compte client ni d'historique de commande |
| **JavaScript natif, un seul fichier** | Rien à charger de plus, cohabite avec le jQuery du site actuel | Pas de composants réutilisables prêts à l'emploi |
| **Amélioration progressive** | L'essentiel fonctionne sans JavaScript, y compris l'envoi de films et la commande | Le choix des photos à tirer, lui, le demande |
| **Prix recalculés côté serveur** | Le navigateur affiche le total, PHP fait foi | Une règle de prix modifiée doit l'être aux deux endroits |
| **SCSS compilé, CSS versionné** | Variables communes, et un thème utilisable sans étape de build | Relancer `npm run build` avant chaque commit de style |
| **Polices et images hébergées avec le site** | Aucun appel à un tiers, politique de sécurité (CSP) stricte | Un service externe doit y être autorisé explicitement |

## Architecture

```mermaid
flowchart LR
    N["Navigateur<br/>theme.css, theme.js"] <--> C["public/index.php<br/>routes, session, sécurité"]
    C --> M["src/<br/>catalogue et règles de prix"]
    M --> D[("data/<br/>JSON")]
    C --> D
    C --> T["themes/latente/templates/<br/>gabarits Smarty"]
    S["themes/latente/_dev/scss/"] -- "npm run build" --> N
```

Chaque requête passe par `public/index.php`. Il vérifie le jeton des formulaires, appelle les règles de `src/`, puis affiche un gabarit.

```text
.
├── public/
│   └── index.php             Contrôleur local, à remplacer par PrestaShop
├── src/
│   ├── Catalog.php           Produits, rayons, filtres et recherche
│   ├── Lab.php               Développement : options et prix
│   ├── Prints.php            Tirages : formats, prix et remises
│   ├── Sessions.php         Sessions : disque en local, Redis en ligne
│   ├── Shops.php             Boutiques : horaires et état d'ouverture
│   └── Workshops.php         Ateliers : contenu, créneaux et places
├── data/
│   ├── references-source.json  Prix et liens relevés sur le site public
│   ├── products.json         Catalogue généré, ne pas modifier à la main
│   ├── shops.json            Boutiques
│   ├── photos.json           Photos, auteurs et licences
│   ├── aide.json             Questions fréquentes, page Aide et chat
│   └── blog.json             Articles de démonstration
├── scripts/
│   └── build-catalog.php     Génère products.json
├── themes/latente/
│   ├── _dev/scss/            Styles sources, un fichier par zone
│   ├── assets/               CSS compilé, JavaScript, polices, images
│   ├── config/               Réglages du thème
│   └── templates/
│       ├── index.tpl         Accueil
│       ├── layouts/          Gabarit commun à toutes les pages
│       ├── _partials/        En-tête, pied de page, cartes, chat
│       ├── funnel/           Les quatre parcours
│       ├── catalog/          Shop, rayons et fiches produit
│       ├── checkout/         Panier, commande et confirmation
│       ├── customer/         Connexion et création de compte
│       ├── cms/              Tarifs, boutiques, aide, blog
│       └── errors/           Messages et page introuvable
├── docs/                     Documentation
├── Dockerfile.vercel         Image servie par Vercel, avec Caddyfile
├── vendor/                   Smarty
└── var/                      Gabarits compilés, hors de Git
```

Pour changer un produit, modifier `scripts/build-catalog.php`, puis :

```bash
php scripts/build-catalog.php
```

## Limites actuelles

- La commande est une simulation : ni paiement, ni e-mail, ni espace client.
- Les photos choisies pour un tirage restent dans le navigateur.
- Les prix ont été relevés le 23 décembre 2026 ; certains montants, comme le retour à 4,90 €, sont des hypothèses.

## Documentation

- [Contexte](docs/contexte.md) : histoire, décisions, état et suite du projet
- [Parcours](docs/parcours.md) : étapes, règles et passage au panier
- [Chat](docs/chat.md) : fonctionnement actuel et branchement d'un prestataire
- [Déploiement](docs/deploiement.md) : mise en ligne sur Vercel, Redis et test de l'image
- [Conception](docs/conception.md) : audit, décisions, hypothèses et plan de test
- [AGENTS.md](AGENTS.md) : guide de reprise pour un LLM ou un nouveau développeur

## Branches

- `concept-latente` : première proposition, conservée telle quelle
- `main` : cette refonte, branche de référence

## Licence

Projet propriétaire, tous droits réservés : aucune réutilisation sans autorisation écrite. Voir [LICENSE](LICENSE).

Smarty, les polices, les photos et la marque Nation Photo restent soumis aux droits de leurs titulaires.
