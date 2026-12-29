# Contexte de la refonte

Ce document permet de reprendre le projet sans en connaître l'histoire. État au 29 décembre 2026. Les règles de travail sont dans [AGENTS.md](../AGENTS.md), le détail des choix d'interface dans [conception.md](conception.md).

## Point de départ

Nation Photo vend des pellicules et des appareils, développe et numérise des films, tire des photos et anime des ateliers. Il a quatre boutiques à Paris et une à Lyon. Son site, nationphoto.com, utilise PrestaShop.

Le site public a été relevé le 23 décembre 2026. Principales frictions :

- le parcours de développement demande « basique ou expert » avant de parler du film ;
- le prix démarre à 0,00 € ;
- la bulle de chat recouvre des options ;
- des avis signalent l'absence de consignes d'envoi et des surprises avec les films vierges ;
- de nombreux liens n'ont pas de nom accessible, et le blanc sur orange manque de contraste.

Ces constats viennent d'une inspection et d'avis publics. **Aucun utilisateur n'a encore été interrogé** : ce sont des hypothèses.

## Deux versions

| Version | Branche | Principe |
| --- | --- | --- |
| Concept Latente | `concept-latente` | Marque, textes et dessins originaux, à partir de l'offre réelle |
| Refonte v1 | `main` | Marque de Nation Photo, quatre parcours, accueil et shop repensés |

La seconde part du code de la première, d'où le nom `latente` dans les chemins.

## Pour qui

- **Débutants** : ils ont un jetable ou un film trouvé et ignorent ce qu'est le C-41. Il leur faut des mots simples, des choix par défaut sûrs et un prix clair.
- **Habitués** : ils veulent choisir le scanner, le traitement ou la marge. Il leur faut des réglages accessibles, sans qu'ils gênent les premiers.

Un même parcours sert les deux : options courantes visibles, réglages experts facultatifs.

## Décisions structurantes

### Produit

| Décision | Raison | Écarté |
| --- | --- | --- |
| Entrer par l'intention : développer, tirer, acheter, réserver | Un débutant connaît son besoin, pas les rayons | Une grille de dix entrées égales |
| Un seul parcours de développement | Personne n'a à se classer avant de commencer | Le choix « basique ou expert » |
| Toutes les questions sur une page, une seule ouverte ; une étape se débloque avec « Continuer » | On avance dans l'ordre, puis on corrige librement ses réponses | Une question par écran |
| Prix complet dès l'arrivée, scan standard compris | Le montant ne surprend pas au panier | Un compteur qui part de 0 € |
| Dépôt demandé en dernier | L'express 1 h dépend de la boutique et du délai | Le dépôt en première question |
| Le parcours pellicule se termine dans le rayon, déjà filtré | Trois réponses réduisent le choix ; les filtres restent modifiables | Une sélection de quatre films au plus, dans le parcours |
| Commande possible en invité | Le compte n'apporte rien à une première commande | Un compte obligatoire |
| Accueil qui oriente, détails sur les pages dédiées | Un message par section se lit mieux | Le carrousel, le chat ouvert à l'arrivée |

### Interface

| Décision | Raison | Écarté |
| --- | --- | --- |
| Logo, ambre, noir et crème de Nation Photo | La refonte doit être reconnue comme une évolution | L'identité Latente |
| Texte noir sur ambre | Contraste suffisant | Le blanc du site actuel |
| Poppins et Archivo condensé | Polices libres, hébergées avec le site | Akrobat, dont la licence n'est pas acquise |
| Une ouverture parmi cinq scènes du labo à manipuler | Elle montre le métier par le geste | Une image fixe |
| Trois formes différentes en bas d'accueil | On distingue boutiques, ateliers et questions | Quatre lignes identiques, jugées monotones |
| Aide automatique locale | Répond aux questions courantes, sans cookie ni tiers | Un chat externe chargé d'office |

### Technique

| Décision | Raison | Conséquence |
| --- | --- | --- |
| Smarty et dossiers d'un thème PrestaShop | Même moteur que le site actuel | Les gabarits sont portables, pas installables tels quels |
| Contrôleur unique `public/index.php` | Fait tourner la maquette sans installer PrestaShop | Il sera jeté, contrairement aux gabarits et styles |
| Règles métier dans `src/`, séparées des gabarits | Elles se relisent et se portent à part | À transformer en module PrestaShop |
| JSON et session | Aucune installation | Ni stock, ni compte, ni historique |
| Conteneur sur Vercel, sessions dans Redis | Vercel n'exécute pas PHP et ne garde pas le disque | Conteneurs en bêta ; une base Redis à relier ([détail](deploiement.md)) |
| JavaScript natif, facultatif | Léger, cohabite avec jQuery | Des calculs de prix existent en double |

## État du projet

| Zone | État |
| --- | --- |
| Accueil, shop, fiches, recherche | Fonctionnels |
| Quatre parcours, panier | Fonctionnels |
| Tarifs, boutiques, aide, à propos, crédits, cookies | Fonctionnels |
| Commande | Simulée : ni paiement, ni e-mail, ni enregistrement |
| Connexion et compte | Écrans présents, sans espace client |
| Envoi des photos à tirer | Non branché : les fichiers restent dans le navigateur |
| Newsletter | Vérifie l'adresse, n'enregistre rien |
| Consentement aux cookies | Choix enregistré, aucun traceur à piloter |
| Chat | Réponses automatiques, sans humain |
| Blog | Articles de démonstration |
| Stocks | Non repris |
| Mise en ligne sur Vercel | Préparée et testée en conteneur local, pas encore déployée |

## À confirmer avec Nation Photo

- Droit d'utiliser le logo et les photos des cinq boutiques, repris du site.
- Règle de l'express, surtout quand scan et tirages sont combinés.
- Prix des formats 110, 126, 127 et plan-film, et des traitements poussé, croisé et inversible.
- Frais de retour à domicile : 4,90 € est un montant fictif.
- Délais : l'accueil du site annonce 48 à 72 h, sa FAQ quatre jours ouvrés. La maquette suit la FAQ.
- Validité de l'offre de première commande, relevée dans un article de février 2025.
- Possibilité d'offrir un atelier avec une carte cadeau de 50 €.

La liste complète est dans [conception.md](conception.md#hypothèses-à-valider).

## Suite proposée

1. **Tester** avec cinq à huit personnes, débutantes et habituées, selon le plan de [conception.md](conception.md#test-utilisateur-proposé).
2. **Contrôler l'accessibilité** avec VoiceOver et NVDA ; les outils automatiques ne suffisent pas.
3. **Valider** les points ci-dessus avec Nation Photo.
4. **Porter vers PrestaShop** : thème, puis catalogue, puis un module pour le développement, les tirages et les ateliers.
5. **Brancher** l'envoi des photos, le paiement, les e-mails et l'espace client.

### Correspondance avec PrestaShop

| Maquette | Cible probable |
| --- | --- |
| `themes/latente/templates/` | Gabarits du thème, variables à relier |
| `themes/latente/_dev/scss/`, `theme.js` | Ressources du thème |
| `src/Catalog.php`, `data/products.json` | Catalogue, catégories et recherche à facettes |
| `src/Lab.php`, `src/Prints.php`, `src/Workshops.php` | Module sur mesure : options, prix et lignes de panier |
| `src/Shops.php`, `data/shops.json` | Magasins de PrestaShop |
| `data/aide.json`, `data/blog.json` | Pages CMS ou module |
| Session, jeton et panier de `public/index.php` | Fonctions natives de PrestaShop |

Cette correspondance est une piste : la version exacte et les modules du site actuel ne sont pas connus.

## Vocabulaire

| Terme | Sens |
| --- | --- |
| C-41, E-6, ECN-2 | Procédés pour films couleur, diapositives et films de cinéma |
| 135, 120, 110 | Formats de film : 35 mm, moyen format, cassette de poche |
| Pochette | Une ligne de développement dans le panier : un ou plusieurs films aux mêmes options |
| Unité | Base de prix du labo, 8 € |
| Tirage de lecture | Petit tirage de toute la pellicule, pour choisir ses images |
| Bandes | Négatifs coupés par quatre vues |
| Poussé ou retenu | Développement prolongé ou réduit pour corriger l'exposition |
