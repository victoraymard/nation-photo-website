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
| Le tunnel demande « basique ou expert » avant de parler du film | Un seul parcours d'envoi ; les réglages experts sont des listes facultatives, déjà réglées sur Standard |
| Le prix démarre à 0,00 € | Prix détaillé visible dès la première étape, recalculé à chaque choix |
| La bulle de chat recouvre une partie des options | Bulle en bas à droite sur toutes les pages, absente du menu ; au clic, elle grandit et devient le panneau de question, qui se replie en bulle à la fermeture ; dans les parcours, elle se place au-dessus de la barre de total sur petit écran, et les prix du récapitulatif se décalent quand la marge ne la contient pas ; « Poser une question » reste au pied de page ; panneau non bloquant |
| Des avis récents signalent l'absence de consignes d'envoi | Consignes et étiquette affichées dès la confirmation |
| Des avis récents évoquent le cas des films vierges | Règle de l'avoir écrite dans la pochette, avant l'achat |
| 62 liens ou boutons sans nom accessible détectés sur l'accueil, blanc sur orange clair | Noms accessibles, contrastes vérifiés, focus visible |

Ces constats viennent d'une inspection et d'avis publics, pas d'entretiens. Ils restent des hypothèses à confirmer.

## Parcours

| Entrée | Questions | Ce que montre l'image |
| --- | --- | --- |
| Faire développer mes films | Film et quantité, type, images et négatifs, tirages, dépôt et délai | Table lumineuse : négatifs, scan et tirages réellement commandés |
| Tirer mes photos | Tirage, format, finition, photos | Le tirage au format choisi, avec la photo du client dès qu'il l'ajoute |
| Acheter une pellicule | Appareil, lumière, rendu | Le film et la taille de son image, puis une photo selon la lumière et le rendu. Le parcours finit dans le shop, filtré |
| Réserver un atelier | Atelier, date, places | Le labo ; la date, l'horaire et l'adresse sont sous la photo, jamais dessus |

Un parcours est une page du site, pas un assistant à part. Règles communes :

- même en-tête, titre, pied de page et logique que le shop. Les choix sont à gauche, dans le sens de lecture ; l'image, le récapitulatif et le total à droite, comme au panier ;
- une question ouverte à la fois. Les autres se résument à leur réponse, avec « Modifier ». Une étape se débloque quand on l'atteint avec « Continuer », puis reste accessible. Les étapes restent en colonne : une barre horizontale a été essayée puis écartée, trop chargée. Faire tenir chaque écran sans défiler (16/9 à 125 %) a aussi été essayé puis écarté, dans les parcours et les tarifs : rendu trop dense ;
- un choix fait se signale par un cadre noir et un fond légèrement teinté, sans barre orange. L'orange plein est réservé à l'étape ouverte et au bouton principal ;
- un seul bouton jaune : « Continuer » tant qu'une question n'a pas été vue, puis « Ajouter au panier », où que l'on soit ;
- une commande qui ne rendrait rien (ni négatifs, ni scan, ni tirage) est arrêtée, avec la marche à suivre ;
- le dépôt arrive en dernier, à côté du délai, car l'express 1 h n'existe qu'en boutique ;
- sur mobile, l'aperçu reste en haut de l'écran pour le développement, les tirages et les pellicules ; le total et le bouton restent en bas.

Remplace la version « une question par écran » : bande de film à étapes verrouillées, en-tête réduit, sans pied de page ni photo. L'aperçu est une illustration : il ne simule ni le rendu d'un film, ni la netteté d'un scan. À vérifier par un test : « commandez un développement avec tirages », puis « changez le type de film ».

Le menu compte six entrées : Développement, Tirages, Pellicules (les trois questions), Shop, Ateliers, Tarifs. Le Shop regroupe pellicules, appareils, accessoires et cartes cadeaux. Le bandeau d'horaires n'apparaît que sur l'accueil et l'aide : ailleurs, il distrait. Les horaires se lisent là où ils servent : page Boutiques, étape Dépôt du développement, confirmation d'un dépôt en boutique.

Les tarifs se lisent par catégorie : cinq onglets, et tous les prix de la catégorie choisie juste en dessous. Les blocs partagent la même place, donc la page ne bouge pas quand on change d'onglet. Le paiement demande de se connecter, de créer un compte ou de continuer en invité ; l'espace client reste à faire. Numérisation et retirage de négatifs restent au catalogue, avec un lien depuis les parcours. Les photos choisies ne quittent pas le navigateur : l'envoi réel reste à brancher.

## Accueil

Lecture de la page d'accueil de nationphoto.com, le 23 décembre 2026.

| Repris | Comment |
| --- | --- |
| La promesse « comme si c'étaient les nôtres », répétée en petit dans deux bandeaux | Titre principal, une seule fois |
| L'aplat ambre et les rayons du pied de page | « Comment ça marche ? ». L'ouverture reste claire, pour que le bandeau des horaires se voie |
| Les catégories en photo | Trois entrées : pellicule, tirages, shop. Le développement n'apparaît que dans l'ouverture |
| Les cinq étapes | Conservées, avec les délais et les prix au même endroit. Le bouton de commande conclut la carte des prix, les tarifs restent en lien |
| Les tirages façon polaroïd | Trois images, chacune liée à la fiche de son film (format écrit), et un bouton vers les trois questions |
| Les photos des cinq façades | Au survol du nom d'une boutique, le polaroïd de sa façade se pose sous la boîte, par-dessus le bord de la barre d'horaires et sans en cacher le texte. Il traverse l'écran, d'où deux durées propres : 0,7 s à l'arrivée, 0,6 s au retour. Rien au doigt : la photo est un plus, jamais une information |
| La note eKomi, les adresses, les questions fréquentes, « Un service en or » | La note a son propre bandeau noir, sous l'ouverture ; le reste est regroupé |
| L'offre de première commande, cachée dans le carrousel | Bloc fixe, avec ses conditions |

L'ouverture montre une étape du labo, tirée au hasard à chaque chargement et jamais deux fois de suite la même : envoi (glisser ses films dans la boîte aux lettres), développement (tirer le film en zigzag dans trois bains : révélateur, fixateur, lavage), scan (glisser du négatif à l'image), tirage (remuer le bain sous la lumière rouge), réception (déchirer la bande de l'enveloppe). Chaque scène se manie à la souris, au doigt et au clavier. `/?etape=envoi`, `dev`, `scan`, `tirage` ou `retour` force une scène.

Les crédits photo ne figurent plus sur l'accueil : ils sont réunis sur `/content/credits`, liée depuis le pied de page. Le menu s'efface en descendant et revient dès qu'on remonte, y compris dans les parcours.

L'accueil sert à orienter : un seul appel à l'action par section, un seul style de h2 (Poppins). Un seul style aussi pour les sous-titres (Archivo condensé, capitales) et pour les textes d'introduction. Les espaces viennent de deux variables : `--sec` entre les sections et dans les aplats, `--head` entre un titre et son contenu. Seule exception, « Vous venez pour autre chose ? », qui propose trois entrées. Itinéraires, téléphone, films précis et articles se trouvent sur les pages de destination.

Bas de page en trois scènes, chacune avec sa forme : la devanture et son store pour les boutiques (le jour), le labo en lumière rouge pour les ateliers (le soir), une conversation qui se termine par le champ où poser sa question. Une version en quatre lignes identiques a été écartée : lisible, mais monotone. À vérifier par un test de repérage : « où déposer un film samedi ? », « à quelle date est le prochain atelier ? ».

Écarté : le carrousel, la grille de dix entrées égales, le texte ambre sur crème, le chat ouvert à l'arrivée.

Le prix d'appel est toujours suivi du prix avec scans (16 €), car c'est le total affiché à l'ouverture du parcours. L'atelier annonce le jour et le lieu, sans prix : l'accueil donne envie, la réservation chiffre ; aucune date n'est affichée ni cochée avant que le visiteur ait choisi son créneau. Une carte cadeau de 50 € se choisit parmi les créneaux de la réservation, pour offrir une place : à confirmer avec la boutique. La bulle de chat s'efface quand le champ de question est à l'écran.

Le mouvement sert à trois choses : montrer un ordre (étapes, question puis réponse), dire qu'un élément s'ouvre (cartes, tirages, flèches), répondre à un geste. Deux durées seulement, `--mv` (0,2 s, réponse) et `--mv-l` (0,45 s, arrivée), et une courbe, `--ease`. Une apparition ne joue qu'une fois ; titres, prix, boutons et formulaire ne sont jamais retardés. Seule exception de durée, le tirage de l'ouverture, qui se révèle en 1,4 s.

Sur mobile, une idée par écran : une phrase dans l'ouverture, le tirage posé sur l'ambre, une ligne par boutique, une seule question d'exemple. Le détail (adresses complètes, HD, 1 h en boutique) reste sur les pages de destination.

À confirmer : l'offre de première commande (article de février 2025, toujours en ligne) et les délais. L'accueil du site annonce 48 à 72 h, sa FAQ quatre jours ouvrés ; la maquette suit la FAQ.

Les quatre pictos du site actuel (rapide, RSE, livraison, paiement) ne sont pas repris sur l'accueil. La livraison et le paiement rassurent dans le panier et à la commande ; les moyens de paiement figurent aussi au pied de page. L'engagement RSE se lit, preuves à l'appui, sur la page À propos. À confirmer : livraison en 24 à 48 h et liste des moyens de paiement, repris du bandeau du site actuel.

## Panier et commande

Corrections issues de la relecture design du 24 décembre 2026 :

- un prix inconnu ne devient jamais un total ferme : « Total provisoire » ou « Sur devis », avec le rappel que rien ne démarre sans accord ;
- pas d'adresse ni de frais de retour quand il n'y a rien à renvoyer ;
- une quantité modifiée est toujours prise en compte ;
- les consignes suivent le format confié, pour qu'un jetable ne soit jamais ouvert ;
- le panier et la confirmation disent que les photos à tirer n'ont pas été envoyées, tant que l'envoi n'est pas branché.

Choix maintenu : à l'identification, la création de compte reste en premier et la commande en invité en dernier. À observer pendant le test utilisateur.

## Shop

- Rayon : un seul niveau pour le type (onglets), une ligne pour affiner et trier. Chaque choix s'applique aussitôt ; seules les options qui donnent un résultat sont proposées, avec leur nombre. Tout fonctionne sans JavaScript.
- Card : photo, nom, format et contenu, rendu et lumière, prix, ajout rapide. Le format est toujours écrit, car un même film existe en 35 mm, 120 et plan-film.
- Fiche : prix, variantes, quantité et achat au premier écran ; retrait, livraison, retour et note de la boutique juste dessous. Compléments et alternatives sont séparés. Sur mobile, le bouton d'achat reste accessible au défilement.
- Ajout au panier sans quitter la page, avec accès direct au panier.
- Les auteurs des photos ne figurent plus sur les fiches : ils restent sur `/content/credits`, lié depuis le pied de page. Les licences CC BY exigent cette mention tant que ces photos sont utilisées.
- La source de chaque prix reste dans `data/products.json`.

## Page introuvable

« Film vierge » : la page 404 montre un film développé sans image, c'est-à-dire une bande orange, avec les vues numérotées 4, 0 et 4. La phrase en dessous dit clairement qu'il s'agit d'une page introuvable, pour ne pas laisser croire à un problème sur une commande.

Toucher une vue déclenche un éclair, et rien n'apparaît : le film reste vierge. Aucun message ne s'affiche sous le film ; seuls les lecteurs d'écran l'annoncent. Sans JavaScript, le dessin reste seul. Le retour à l'accueil est la seule action principale. Le dessin prend une liberté : la bande a la couleur d'un film développé, mais on peut encore y déclencher.

## Accessibilité

Cible WCAG 2.2 AA : vrais boutons radio, groupes nommés, navigation clavier, cibles de 44 px, focus déplacé à chaque étape, total annoncé, résumé d'erreurs lié aux champs, animations coupées sur demande. Les parcours d'envoi et d'achat fonctionnent aussi sans JavaScript ; le choix des photos à tirer le demande. Les outils automatiques ne couvrent qu'une partie des critères : un essai VoiceOver et NVDA reste nécessaire.

## Marque et images

Logo, ambre `#feb125`, noir et crème relevés sur le site. Texte noir sur ambre : le blanc n'est pas assez contrasté. Poppins pour les titres ; Archivo condensé remplace Akrobat, dont la licence n'est pas acquise. Pictogrammes redessinés en une série : tracé gris, fond blanc, un aplat.

Photos de Wikimedia Commons sous licence libre, auteurs dans `data/photos.json` et sur `/content/credits`. Les produits sans photo exacte gardent un pictogramme. Les avis affichés sont ceux de la boutique (eKomi), jamais présentés comme des avis produit.

## Hypothèses à valider

- Le site public n'annonce qu'un créneau d'atelier : le mardi à 19 h.
- Express : + 1 unité sur le développement et + 1 unité sur les images, une seule fois si scan et tirages sont combinés (doublé en E-6).
- Prix issus de la grille publique ; le tunnel en ligne peut différer.
- Retour à domicile à 4,90 € : montant fictif.
- 110, plan-film et Super 8 ne sont pas chiffrés au développement.
- Traitements poussé, croisé et inversible : prix à confirmer par le labo.
- Calendrier et pêle-mêle : prix compris par tirage.
- Appareils jetables : la règle « 100 g, environ 4 films par enveloppe » reste à vérifier pour eux.
- Traitement manuel : le parcours annonce quatre jours ouvrés ou 48 h en express, l'aide environ une semaine. Laissé tel quel, à trancher avec le labo.
- Les stocks ne sont pas repris.

## Test utilisateur proposé

Cinq à huit personnes, débutantes et habituées. Tâches : commander le développement d'un jetable avec tirages ; choisir une pellicule pour une soirée ; commander trois tirages ; retrouver comment envoyer ses films. Mesurer complétion, temps, erreurs et SUS.
