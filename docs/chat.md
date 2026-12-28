# Chat

## Fonctionnement actuel

Le chat est une aide automatique locale : il compare la question à une liste de mots et affiche une réponse prête. Rien n'est envoyé ni enregistré.

On l'ouvre par :

- la bulle flottante (`.js-chat`), en bas à droite de toutes les pages, qui se transforme en panneau au clic ;
- le lien « Poser une question » du pied de page (`.js-chat-open`) ;
- le champ de question de l'accueil (`.js-ask`), qui transmet directement la question.

« Parler à une personne » donne le téléphone et les boutiques. Une réponse humaine dans le chat demande un prestataire.

| Rôle | Fichier |
| --- | --- |
| Panneau et bulle | `themes/latente/templates/_partials/chat.tpl` |
| Lien d'ouverture | `themes/latente/templates/_partials/chat-button.tpl` |
| Comportement et sujets complémentaires | bloc « Chat » de `themes/latente/assets/js/theme.js` |
| Questions et réponses | `data/aide.json`, partagé avec la page Aide |

## Modifier les réponses

Chaque entrée de `data/aide.json` contient :

| Champ | Rôle |
| --- | --- |
| `q` | Question affichée sur la page Aide |
| `a` | Réponse |
| `keys` | Débuts de mots reconnus, en minuscules et sans accents. Les expressions régulières sont acceptées |
| `link` | Facultatif : adresse et texte du lien, dans le chat et sur la page Aide |
| `id` | Facultatif : ancre de la question sur la page Aide |
| `open` | Facultatif : question dépliée à l'arrivée sur la page Aide |

Le sujet qui partage le plus de mots avec la question l'emporte ; à égalité, le premier de la liste.

Les sujets propres au chat (ateliers, horaires, tarifs, choix d'une pellicule) sont dans `theme.js`. Leurs prix et horaires y sont écrits en toutes lettres : les mettre à jour en même temps que `src/` et `data/`.

## Brancher un prestataire

Exemple avec Crisp :

1. **Consentement** : ne charger le script qu'une fois le choix de la personne connu. La fonction `consent()` de `public/index.php` lit aujourd'hui deux catégories, audience et réseaux ; décider si le chat rejoint l'une d'elles ou en demande une nouvelle.
2. **Sécurité** : autoriser les domaines du prestataire dans l'en-tête `Content-Security-Policy`, défini dans `show()` (`public/index.php`). Reprendre la liste de sa documentation, sans ouvrir la règle à tous les domaines.
3. **Ouverture** : dans le bloc « Chat » de `theme.js`, remplacer l'ouverture du panneau par l'appel du prestataire, pour les trois accès cités plus haut.
4. **Question de l'accueil** : transmettre le texte saisi, pour ne pas le faire retaper.
5. **Repli** : garder l'aide automatique si la personne refuse les cookies ou si le service ne répond pas.
6. **Textes** : retirer du panneau la mention « rien n'est envoyé » et compléter la page Cookies.

À vérifier ensuite : ouverture et fermeture au clavier, retour du focus, et aucun appel au prestataire avant consentement.
