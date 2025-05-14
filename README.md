# 🚀 Le Partenaire — Deploiement via gitlab sur un cluster kubernetes sur azure via AKS

> **Projet fil rouge DevOps – M1 2025**  
> Déploiement CI/CD avec GitLab, Docker, WSL2, et registre Harbor auto-hébergé.

---

## 🧩 Présentation

**Le Partenaire** est une application web conteneurisée, conçue pour démontrer une chaîne CI/CD complète :

- 🔧 Build d'image Docker
- 📦 Hébergement privé via Harbor (HTTP)
- 🚀 Déploiement automatisé avec GitLab CI/CD
- 🌐 Architecture fullstack (backend + frontend)

---

## 🛠️ Technologies utilisées

| Composant       | Stack utilisée                  |
|-----------------|----------------------------------|
| Backend         | Node.js (Express) / Flask / etc. |
| Frontend        | React / Vue / HTML-CSS           |
| Conteneurisation| Docker                           |
| Registre privé  | Harbor (sans HTTPS)              |
| CI/CD           | GitLab Pipelines                 |
| Environnement   | WSL2 sous Windows 11             |

---

## 📂 Structure du projet

---

## ⚙️ Prérequis

- ✅ Docker Desktop avec WSL2 actif
- ✅ Harbor installé en local ou distant (`4.178.186.50`)
- ✅ `daemon.json` configuré avec l'insecure registry :

```json
{
  "insecure-registries": ["4.178.186.50"]
}
docker build -t Le Partenaire:latest .

docker tag monapp:latest 4.178.186.50/root/ Le Partenaire:latest
docker push 4.178.186.50/root/ Le Partenaire:latest
