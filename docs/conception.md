# Audit et décisions de conception

Relevé du 23 décembre 2026 sur nationphoto.com.

## Technologie observée

| Couche | Site actuel | Prototype |
| --- | --- | --- |
| Boutique | PrestaShop (cookie, robots.txt, objet JS `prestashop`) | Contrôleur PHP local, URL proches de PrestaShop |
| Gabarits | Thème sur mesure, `themes/nationphoto` | Smarty, `themes/latente`, même découpage de dossiers |
| Styles | CSS compilé, plusieurs familles Google Fonts | SCSS compilé, une police variable auto-hébergée |
| Scripts | jQuery 3.5.1, module de tirage, chat, avis, consentement, GTM | Un fichier JS sans dépendance, compatible avec jQuery |
| Diffusion | Cloudflare | Local |

Le prototype n'est pas un thème installable en l'état : les variables devront être reliées aux contrôleurs et aux modules PrestaShop (panier, commande, paiement, configurateur).

## Frictions observées et réponses

| Constat | Réponse |
| --- | --- |
| Le tunnel demande « basique ou expert » avant de parler du film | L'accueil demande ce que la personne a entre les mains |
| Le prix démarre à 0,00 € | Prix détaillé visible dès la première étape, recalculé à chaque choix |
| La bulle de chat recouvre une partie des options | Aucun élément flottant sur les choix ; barre de total sur mobile |
| Des avis récents signalent l'absence de consignes d'envoi | Consignes et étiquette affichées dès la confirmation |
| Des avis récents évoquent le cas des films vierges | Règle de l'avoir écrite dans la pochette, avant l'achat |
| 62 liens ou boutons sans nom accessible détectés sur l'accueil, blanc sur orange clair | Noms accessibles, contrastes vérifiés, focus visible |

Ces constats viennent d'une inspection et d'avis publics, pas d'entretiens. Ils restent des hypothèses à confirmer.

## Parcours

1. Développer : film, images, papier, retour, panier, commande, consignes d'envoi.
2. Acheter : besoin de lumière ou format, fiche, panier. La fiche d'un film propose son développement prérempli.
3. Commander sans compte, sur une page. Aucune case payante cachée ; le scan standard est présélectionné, avec son prix.

## Accessibilité

Cible WCAG 2.2 AA : vrais boutons radio, groupes nommés, navigation clavier, cibles de 44 px, focus déplacé à chaque étape, total annoncé, résumé d'erreurs lié aux champs, animations coupées sur demande. Le tunnel fonctionne aussi sans JavaScript. Les outils automatiques ne couvrent qu'une partie des critères : un essai VoiceOver et NVDA reste nécessaire.

## Hypothèses à valider

- Express : + 1 unité sur le développement et + 1 unité sur les images, une seule fois si scan et tirages sont combinés (doublé en E-6).
- Prix issus de la grille publique ; le tunnel en ligne peut différer.
- Retour à domicile à 4,90 € : montant fictif.
- 110, plan-film et Super 8 ne sont pas chiffrés au développement.
- Les stocks ne sont pas repris.

## Test utilisateur proposé

Cinq à huit personnes, débutantes et habituées. Tâches : commander le développement d'un jetable avec tirages ; choisir une pellicule pour une soirée ; retrouver comment envoyer ses films. Mesurer complétion, temps, erreurs et SUS.
