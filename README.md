# 🚀 Le partenaire- Déploiement Sur le cluster Kubernetes sur Azure via AKS













Ce projet contient l'image Docker de `Le partenaire`, une application web minimaliste déployée via un registre privé Harbor.

## 📦 Contenu

- `Dockerfile` : Définit l'image de `MonApp`
- `monapp/` : Code source de l'application
- `README.md` : Documentation du projet

## 🛠️ Prérequis

- Docker Desktop installé et fonctionnel
- Accès à un registre Harbor (ex: `4.178.186.50`)
- Accès à une machine Ubuntu WSL ou Linux

## 🔧 Build de l'image Docker

```bash
docker build -t monapp:latest .
