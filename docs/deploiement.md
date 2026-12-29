# Déploiement sur Vercel

La maquette tourne sur Vercel dans un conteneur : Vercel n'exécute pas PHP nativement. Les conteneurs y sont en bêta (décembre 2026).

## Fonctionnement

| Élément | Rôle |
| --- | --- |
| `Dockerfile.vercel` | Image FrankenPHP (serveur web et PHP 8.4), détectée par Vercel à la racine |
| `Caddyfile` | Sert les fichiers du thème, envoie le reste à `public/index.php` |
| `.dockerignore` | Liste fermée des dossiers copiés dans l'image |
| `src/Sessions.php` | Sessions dans Redis si une adresse est fournie, sinon sur disque |

Un conteneur s'arrête après 5 minutes sans visite et son disque n'est ni gardé ni partagé. Le panier est donc dans Redis, pendant 4 heures après la dernière visite. Si Redis ne répond pas, le site affiche une page 503.

En local, `npm start` fonctionne comme avant, sans Redis ni Docker.

## Variables d'environnement

| Variable | Valeur | Où |
| --- | --- | --- |
| `REDIS_URL` ou `KV_URL` | `rediss://utilisateur:motdepasse@hote:port` | Ajoutée par l'intégration Redis |
| `SMARTY_COMPILE_DIR` | `/tmp/smarty` | Déjà dans l'image |
| `PORT` | `80` | Déjà dans l'image |

L'adresse doit commencer par `rediss://` : la connexion est chiffrée. `redis://` est réservé aux tests locaux, et l'adresse REST (`https://`) ne convient pas. Ne jamais écrire ces valeurs dans Git.

## Première mise en ligne

1. Dans Vercel, importer le dépôt GitHub. Garder le mode conteneur, sans commande de build.
2. Dans **Storage**, créer une base **Upstash Redis**, sans préfixe de variable, et la relier au projet pour Production et Preview, dans une région proche de celle des fonctions. L'offre gratuite de Redis Cloud ne chiffre pas la connexion : l'éviter.
3. Vérifier que `REDIS_URL` ou `KV_URL` existe dans **Settings > Environment Variables**, et commence par `rediss://`, puis redéployer.
4. Dans **Settings > Deployment Protection**, choisir Vercel Authentication sur **All Deployments** : « Standard Protection » laisse le domaine de production ouvert. Seules les personnes ayant accès au projet Vercel verront le site ; prévoir un autre accès pour les tests utilisateurs. La maquette porte le nom de Nation Photo sans être officielle.
5. Demander à l'agent `vercel-checker` de contrôler l'adresse obtenue.

## Tester l'image en local

Docker doit être lancé.

```bash
docker build -f Dockerfile.vercel -t nation-photo-test .
```

```bash
docker run --rm -p 8081:80 nation-photo-test
```

Le site répond sur <http://localhost:8081>, avec des sessions sur disque. L'agent `vercel-checker` décrit le test complet, avec Redis et deux instances.
