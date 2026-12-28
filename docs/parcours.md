# Architecture des parcours

Quatre parcours mènent de l'intention au panier. Ils partagent la même page, la même mécanique et la même commande. Les raisons de ces choix sont dans [conception.md](conception.md).

## Vue d'ensemble

```mermaid
flowchart TD
    A["Accueil, menu, fiches produit"] --> E["Développer mes films<br/>/parcours-argentique"]
    A --> T["Tirer mes photos<br/>/parcours-tirages"]
    A --> F["Acheter une pellicule<br/>/parcours-pellicules"]
    A --> W["Réserver un atelier<br/>/parcours-ateliers"]
    A --> S["Shop<br/>/shop"]
    F --> P["Fiche produit"]
    S --> P
    E --> B["Panier<br/>/panier"]
    T --> B
    W --> B
    P --> B
    P -. "développement prérempli" .-> E
    B -. "modifier une pochette" .-> E
    B --> I["Identification<br/>/commande/identification"]
    I --> C["Commande<br/>/commande"]
    C --> K["Confirmation<br/>/commande/confirmation"]
```

## Mécanique commune

1. Une seule question est ouverte. Une étape s'ouvre au clic seulement après avoir été atteinte avec « Continuer » ; ensuite, sa réponse reste affichée et modifiable. Une ligne du panier rouverte avec `?modifier=` donne accès à toutes les étapes.
   Les étapes se suivent en colonne ; celles à venir sont grisées.
2. Le bouton principal indique « Continuer » tant qu'une question n'a pas été vue, puis l'action finale.
3. L'aperçu, le récapitulatif et le total suivent chaque choix.
4. Une réponse manquante est signalée à son étape, avant d'ouvrir la suivante. À la validation, elle rouvre la question concernée, avec un message.
5. Le serveur contrôle à nouveau les choix et calcule le prix qui fait foi.

| Rôle | Fichier |
| --- | --- |
| En-tête de question | `themes/latente/templates/funnel/step.tpl` |
| Bouton de progression | `themes/latente/templates/funnel/nav.tpl` |
| Ouverture, réponses, validation | fonction `funnel` dans `themes/latente/assets/js/theme.js` |
| Routes et ajout au panier | `public/index.php` |

## Développer mes films

```mermaid
flowchart LR
    Q1["1. Film<br/>format, quantité"] --> Q2["2. Type de film<br/>procédé, traitement"] --> Q3["3. Images<br/>scan, négatifs"] --> Q4["4. Tirages<br/>format, finition"] --> Q5["5. Dépôt<br/>courrier ou boutique, délai"] --> V{"Quelque chose<br/>à rendre ?"}
    V -- "oui" --> P["Panier"]
    V -- "non" --> Q3
```

- Gabarit `funnel/envoi.tpl`, règles `src/Lab.php`, envoi vers `/panier/labo`.
- Un appareil jetable n'accepte que la couleur C-41 ou le noir et blanc.
- L'express prend 1 h en boutique pour un film couleur C-41 en traitement standard, hors « Autre format ». Sinon, 48 h au labo.
- « Autre format » s'ouvre sur la cassette 110. Le dessin et la table lumineuse suivent le type choisi : 110, 126, 127, plan-film.
- « Autre format » n'a pas de prix public : la pochette part au panier à confirmer. Les traitements poussé, croisé et inversible demandent aussi une confirmation.
- Une pochette sans négatifs, ni scan, ni tirage est refusée, dans le navigateur et par le serveur, avec un message sous le choix des négatifs. Le navigateur attend que l'étape Tirages ait été vue : on peut ne vouloir que des tirages.
- `?format=120&process=bw` préremplit le parcours ; `?modifier={clé}` rouvre une pochette du panier.

## Tirer mes photos

```mermaid
flowchart LR
    Q1["1. Tirage"] --> Q2["2. Format"] --> Q3["3. Finition<br/>marge"] --> Q4["4. Photos<br/>exemplaires"] --> V{"Assez<br/>de photos ?"}
    V -- "oui" --> P["Panier"]
    V -- "non" --> Q4
```

- Gabarit `funnel/tirages.tpl`, règles `src/Prints.php`, envoi vers `/panier/tirage`.
- Il faut une photo au minimum, deux pour un pêle-mêle, en JPEG, PNG ou WebP.
- Sur les tirages classiques, la remise est de 10 % au-delà de 30 exemplaires, 20 % au-delà de 60 et 30 % au-delà de 100.
- Une netteté insuffisante au format choisi est signalée, sans bloquer.
- Les photos ne quittent pas le navigateur : seuls les options et le nombre de photos rejoignent le panier, qui le signale. Ce parcours demande JavaScript.
- `?modifier={clé}` rouvre des tirages du panier. Le nombre de photos est gardé, sans aperçu.

## Acheter une pellicule

```mermaid
flowchart LR
    Q1["1. Appareil"] --> V{"Film<br/>instantané ?"}
    V -- "non" --> Q2["2. Lumière"] --> Q3["3. Rendu"] --> R["Rayon Pellicules<br/>filtré"]
    V -- "oui" --> R
```

- Gabarit `funnel/achat.tpl`, données `src/Catalog.php`.
- Chaque réponse affiche le nombre de films restants ; celles qui n'en laissent aucun sont désactivées. Le nombre annoncé sur le bouton est celui du rayon.
- Le parcours se termine sur `/10-pellicules`, avec le format, la lumière et le rendu déjà filtrés. Le rendu « Couleur » est coché par défaut ; s'il n'existe pas pour le film choisi, le premier rendu disponible le remplace.
- L'aperçu suit la question ouverte : le film et la taille de son image, puis la lumière, puis le rendu.
- Un film instantané n'a ni lumière ni rendu : le rayon ignore ces deux filtres.
- Sans JavaScript, le formulaire mène au rayon Pellicules, filtré ; « Les deux me vont » est alors coché, pour ne pas filtrer un rendu qui n'existe pas. Seule combinaison sans résultat : une cassette 110 de plus de 400 ISO, absente du catalogue.

## Réserver un atelier

```mermaid
flowchart LR
    Q1["1. Atelier"] --> Q2["2. Date<br/>ou carte cadeau"] --> V{"Date ou carte<br/>choisie ?"}
    V -- "non" --> Q2
    V -- "oui" --> Q3["3. Places<br/>ou nombre de cartes"] --> P["Panier"]
```

- Gabarit `funnel/ateliers.tpl`, règles `src/Workshops.php`, envoi vers `/panier/atelier`.
- Aucune date n'est cochée d'avance. « Continuer » demande une date avant de passer aux places.
- Quatre places au maximum, et une seule réservation par date : la dernière remplace la précédente. L'ajout au panier d'un produit ne permet pas de contourner cette règle. Une date passée est refusée par le serveur.
- La carte cadeau remplace la date : elle rejoint le panier comme un produit.
- L'atelier de développement demande aussi si le film repart avec la personne ou reste au labo.
- `?date={identifiant}` et `?type=dev`, `tirage` ou `contact` préremplissent le parcours.

## Du panier à la confirmation

```mermaid
flowchart LR
    B["Panier"] --> I{"Identification"}
    I -- "connexion" --> C["Commande"]
    I -- "nouveau compte" --> C
    I -- "invité" --> C
    C --> R{"Article<br/>à remettre ?"}
    R -- "oui" --> D["Domicile ou boutique"] --> K["Confirmation<br/>et consignes"]
    R -- "non" --> K
```

- Le panier est un seul formulaire. Une quantité est enregistrée dès qu'elle change ; sans JavaScript, « Passer commande » enregistre toutes les quantités.
- À une quantité de 1, le « − » devient une corbeille qui retire l'article. Sans JavaScript, la corbeille reste toujours visible.
- Si un prix reste à confirmer, le total devient « provisoire » du panier à la confirmation, ou « Sur devis » si rien n'est chiffré.
- Le retour à domicile coûte 4,90 €, un montant fictif. Le retrait en boutique est gratuit.
- Si tous les films sont déposés en boutique, le retrait y est proposé d'office.
- Une carte cadeau, un atelier ou un scan sans négatifs rendus ni tirage ne demande ni adresse ni frais de retour.
- La confirmation récapitule la commande et adapte ses consignes : étiquette d'envoi, dépôt en boutique, matériel d'atelier, et préparation propre à chaque format (`Lab::PREP`). Un appareil jetable se confie entier.
- Tout est simulé : le mot de passe n'est ni vérifié ni conservé, et aucun paiement n'a lieu.
