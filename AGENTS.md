# Guide de reprise pour un LLM

À lire avant toute modification. Ce fichier dit comment travailler sur le projet ; [docs/contexte.md](docs/contexte.md) explique d'où il vient, ce qui a été décidé et ce qui reste à faire.

## L'essentiel

- **Quoi** : maquette fonctionnelle, non officielle, d'une refonte du site de Nation Photo (boutique et labo argentique).
- **Pour quoi** : tester des parcours plus simples, puis pouvoir les porter sur PrestaShop.
- **Avec quoi** : PHP 8.2+, Smarty 5, SCSS, JavaScript natif. Ni framework, ni base de données.
- **Langue** : tout est en français, interface, commentaires et documentation.
- **Branche de référence** : `main`. Partir de `main` à jour pour toute nouvelle branche. Ne pas modifier `concept-latente`, qui conserve la première proposition.

`latente` est le nom de la première proposition. Il reste dans les chemins (`themes/latente/`), le nom de session et les titres de `public/index.php`, où `show()` le remplace par le nom de `brand.json`. Ce n'est pas un oubli : ne pas renommer sans demande.

## Quel document lire

| Besoin | Document |
| --- | --- |
| Lancer le projet, structure des dossiers | [README.md](README.md) |
| Histoire, décisions, état, suite | [docs/contexte.md](docs/contexte.md) |
| Étapes et règles d'un parcours | [docs/parcours.md](docs/parcours.md) |
| Détail des choix d'interface, hypothèses, test utilisateur | [docs/conception.md](docs/conception.md) |
| Aide automatique et prestataire de chat | [docs/chat.md](docs/chat.md) |
| Mise en ligne sur Vercel, Redis | [docs/deploiement.md](docs/deploiement.md) |

## Où modifier quoi

| Sujet | Fichiers |
| --- | --- |
| Route, panier, commande, en-têtes de sécurité | `public/index.php` |
| Sessions et Redis | `src/Sessions.php` |
| Conteneur Vercel | `Dockerfile.vercel`, `Caddyfile`, `.dockerignore` |
| Règles et prix du développement | `src/Lab.php` et bloc `#lab` de `theme.js` |
| Règles et prix des tirages | `src/Prints.php` et bloc `#prints` de `theme.js` |
| Ateliers | `src/Workshops.php` et bloc `#work` de `theme.js` |
| Produits | `scripts/build-catalog.php`, puis `php scripts/build-catalog.php` |
| Boutiques et horaires | `data/shops.json` et `src/Shops.php` |
| Questions fréquentes | `data/aide.json` |
| Photos et licences | `data/photos.json`, fichier `themes/latente/assets/photos/{id}-1.jpg` |
| Nom, logo, couleurs | `themes/latente/config/brand.json` |
| Styles | `themes/latente/_dev/scss/`, puis `npm run build` |
| Comportements | `themes/latente/assets/js/theme.js`, sans étape de build |

Styles par zone : `_tokens` (variables), `_base`, `_brand` (charte), `_chrome` (en-tête et pied de page), `_accueil` et `_scenes` (accueil), `_catalog`, `_parcours`, `_checkout`. Deux noms trompent : `_funnel` contient le blog et les articles ; les parcours sont dans `_parcours`.

## Règles à respecter

**Fichiers générés.** Ne jamais modifier à la main `themes/latente/assets/css/theme.css` ni `data/products.json`. Tous deux sont versionnés : commiter la source et le résultat ensemble.

**Prix.** PHP fait foi, le JavaScript reproduit le calcul pour l'affichage. Une règle modifiée d'un seul côté crée un écart entre le parcours et le panier. Ne jamais inventer un prix : sans source, afficher « Sur devis » ou inscrire l'hypothèse dans `docs/conception.md`.

**Sécurité.**

- Tout formulaire en POST contient `<input type="hidden" name="token" value="{$token}">`.
- Les entrées passent par `Lab::clean`, `Prints::clean` ou `Workshops::clean`, qui n'acceptent que des valeurs connues.
- La session refuse les identifiants inconnus et en change à l'identification (`session_regenerate_id`). Garder ce renouvellement pour toute nouvelle connexion.
- Smarty échappe tout par défaut. `nofilter` est réservé au JSON encodé avec `JSON_HEX_TAG`.
- La politique CSP interdit les scripts intégrés aux pages et tout domaine externe. Le JavaScript va dans `theme.js`.

**Accessibilité.** Cible WCAG 2.2 AA : vrais boutons radio dans des groupes nommés, cibles de 44 px, focus visible, tout au clavier, mouvement coupé avec `prefers-reduced-motion`. Texte noir sur l'ambre, jamais blanc.

**Sans JavaScript.** Une page doit rester utilisable. Seule exception admise : le choix des photos à tirer.

**Interface.**

- Un seul appel à l'action principal par section, une seule question ouverte par parcours.
- Reprendre les variables de `_tokens.scss` pour les couleurs, espaces et durées. Deux durées d'animation : `--mv` et `--mv-l`.
- Ne jamais retarder l'affichage d'un titre, d'un prix, d'un bouton ou d'un formulaire.
- Textes courts, vouvoiement, phrases simples, un terme technique toujours expliqué.
- Les avis eKomi concernent la boutique : ne pas les présenter comme des avis produit.

**Style de code.** Le code est volontairement compact. Suivre la forme du fichier modifié, sans le reformater en passant. Pas de nouvelle dépendance sans accord.

**Commits.** En français. Ne pas y mentionner d'assistant IA ni ajouter de ligne `Co-Authored-By`. Commiter ou pousser seulement sur demande.

## Pièges connus

Ces valeurs sont écrites à plusieurs endroits. Les modifier ensemble :

| Valeur | Emplacements |
| --- | --- |
| Unité de 8 €, express, options | `src/Lab.php`, `theme.js` |
| Remises sur les tirages (30, 60, 100) | `src/Prints.php`, `theme.js` |
| Atelier à 50 € | `data/products.json` via les références relevées, `theme.js` |
| Carte cadeau 50 € (`22037`) | `public/index.php`, `scripts/build-catalog.php` |
| Retour à 4,90 € | trois fois dans `public/index.php` |
| Horaires | `data/shops.json`, `src/Shops.php`, `index.tpl`, réponses du chat dans `theme.js` |
| Liste des boutiques | `data/shops.json`, `Lab::SHOPS` |

- Les dates d'atelier sont fixes, du 5 janvier au 30 mars 2027. Après cette date, le serveur refuse toute réservation : il faut de nouvelles références.
- L'ouverture de l'accueil change au hasard. Pour une capture ou un test, forcer la scène : `/?etape=envoi`, `dev`, `scan`, `tirage` ou `retour`.
- `src/Shops.php` dépend de l'heure réelle, des dimanches et des jours fériés.
- `.dockerignore` est une liste fermée : un nouveau dossier lu par PHP doit y être ajouté, ainsi que dans `Dockerfile.vercel`. Une nouvelle extension PHP aussi, dans ce dernier.
- Les gabarits compilés sont dans `var/`. En cas d'affichage périmé, vider `var/compile`.

## Vérifier son travail

Il n'y a pas de tests automatisés. Après chaque modification :

1. `npm run build` si un fichier SCSS a changé ; `php -l` sur chaque fichier PHP modifié.
2. `npm start`, puis ouvrir <http://localhost:8080>.
3. Refaire le parcours touché jusqu'à la confirmation. Le total doit être le même dans le parcours, le panier et la commande.
4. Contrôler à 375 px et en grand écran, au clavier, et sans JavaScript si le balisage a changé.
5. Vérifier l'absence d'erreur dans la console. `axe-core` est installé pour un contrôle d'accessibilité, sans script dédié.

## Agents de relecture

L'agent `product-designer` (`.claude/agents/product-designer.md`) contrôle la cohérence de l'interface, son utilisabilité et l'attrait de l'expérience. Le solliciter avant de concevoir un écran et après toute modification visible. Il recommande sans modifier les fichiers. Un problème critique ou majeur se corrige avant de commiter.

L'agent `security-reviewer` (`.claude/agents/security-reviewer.md`) cherche les failles exploitables. Le solliciter après toute modification d'une route, d'un formulaire, du panier, de la session, d'un en-tête HTTP ou d'une dépendance, et avant une mise en ligne. Une faille critique ou élevée se corrige avant de commiter.

L'agent `vercel-checker` (`.claude/agents/vercel-checker.md`) contrôle le conteneur, les sessions Redis et la configuration Vercel. Le solliciter après toute modification du conteneur ou des sessions, avant et après un déploiement. Un problème bloquant se corrige avant de déployer.

Un outil qui ne gère pas les agents de Claude Code peut suivre ces fichiers comme des grilles de relecture.

## Documentation

Mettre à jour la documentation dans le même commit : règle de parcours dans `docs/parcours.md`, choix d'interface ou hypothèse dans `docs/conception.md`, décision de fond ou état du projet dans `docs/contexte.md`.
