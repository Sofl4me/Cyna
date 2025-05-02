# Utiliser une image légère contenant Git
FROM alpine:latest

# Installer Git
RUN apk add --no-cache git

# Définir un répertoire de travail
WORKDIR /app

# Commande par défaut
CMD ["git", "--version"]
