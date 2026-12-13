# Mini-projet 3 BIS — Intégration des Systèmes d'Information



## 1. Présentation du projet

Ce projet consiste à mettre en place une architecture composée de plusieurs services Docker et à automatiser le déploiement d'une application web avec Jenkins et GitHub.

L'application permet de consulter une collection de restaurants stockée dans MongoDB et affichée sur une page web servie par Nginx.

## 2. Architecture

Le projet utilise les composants suivants :

| Composant    | Rôle                                             |
| ------------ | ------------------------------------------------ |
| MongoDB      | Stockage des données des restaurants             |
| Nginx 1      | Premier serveur web (HTTP/HTTPS)                 |
| Nginx 2      | Deuxième serveur web (HTTP/HTTPS)                |
| Jenkins      | Automatisation du déploiement                    |
| GitHub       | Gestion du code source et des versions           |
| Nginx-deploy | Nouveau serveur créé automatiquement par Jenkins |

Tous les conteneurs communiquent à travers le réseau Docker `bis_network`.

### Ports utilisés

| Service      | Adresse d'accès                      |
| ------------ | ------------------------------------ |
| MongoDB      | `localhost:27017`                    |
| Jenkins      | `localhost:8080`                     |
| Nginx 1      | `localhost:80` et `localhost:443`    |
| Nginx 2      | `localhost:8081` et `localhost:8443` |
| Nginx-deploy | `localhost:8082`                     |

## 3. Technologies utilisées

- Docker et Docker Compose
- MongoDB
- Nginx
- Jenkins
- Git et GitHub
- PowerShell
- HTML, CSS et JavaScript

## 4. Installation et démarrage

### Prérequis

- Windows
- Docker Desktop avec WSL 2
- Git for Windows

Ouvrir PowerShell à la racine du projet et exécuter :

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Lancement du projet

Exécuter les scripts dans l'ordre :

```powershell
.\scripts\00-setup.ps1
.\scripts\01-start.ps1
```

Vérifier ensuite les données MongoDB :

```powershell
.\scripts\03-mongo-checks.ps1
```

Pour vérifier les conteneurs, les ports et les services :

```powershell
.\scripts\05-verify.ps1
```

## 5. Accès à l'application

Après le démarrage, les services sont accessibles depuis le navigateur :

- Nginx 1 : [http://localhost](http://localhost)
- Nginx 1 HTTPS : [https://localhost](https://localhost)
- Nginx 2 : [http://localhost:8081](http://localhost:8081)
- Nginx 2 HTTPS : [https://localhost:8443](https://localhost:8443)
- Jenkins : [http://localhost:8080](http://localhost:8080)

Les certificats HTTPS sont auto-signés. Le navigateur peut donc afficher un avertissement de sécurité.

## 6. Déploiement automatique avec Jenkins

Le projet utilise un pipeline Jenkins pour automatiser le déploiement de l'application.

Le fonctionnement est le suivant :

1. Le développeur modifie les fichiers du projet.
2. Il enregistre ses modifications sur la branche `develop` de GitHub.
3. Jenkins détecte les changements grâce à Poll SCM.
4. Le pipeline récupère les fichiers du dépôt.
5. Jenkins crée le conteneur `nginx-deploy` s'il n'existe pas.
6. Les fichiers modifiés de l'application sont copiés dans ce conteneur.
7. Jenkins vérifie que le serveur répond correctement.

L'application déployée est accessible à l'adresse :

[http://localhost:8082](http://localhost:8082)

## 7. Gestion des versions

Le projet utilise deux branches Git :

- `main` : version principale du projet.
- `develop` : branche utilisée pour le développement.

Les modifications sont réalisées sur `develop`, puis intégrées dans `main` après validation.

## 8. Nettoyage

Pour arrêter et supprimer les conteneurs sans supprimer les volumes :

```powershell
.\scripts\06-cleanup.ps1
```

Pour supprimer également les volumes :

```powershell
.\scripts\06-cleanup.ps1 -Volumes
```

**Remarque :** la suppression des volumes entraîne la perte des données persistantes.

---

Pour plus de détails sur l'architecture, les configurations, les tests réalisés et les résultats obtenus, consulter le rapport du mini-projet.

## Project report

See the PDF report in [`docs/`](docs/).

## Contributors

Academic group project developed by:
- Takwa Kbaier
- Eya Feki
- Fatma Ben Hamouda
- Sywar Ajbouni
