FROM odoo:latest

# Installer les dépendances (si nécessaire)
USER root
RUN apt-get update && apt-get install -y python3-pip

# Créer le dossier des addons
RUN mkdir -p /mnt/extra-addons

# Copier les modules personnalisés (ici Payroll)
COPY custom_addons/payroll /mnt/extra-addons/payroll

# Changer les permissions pour Odoo
RUN chown -R odoo:odoo /mnt/extra-addons/

# Passer à l'utilisateur Odoo
USER odoo

# Spécifier le chemin des addons et préinstaller Payroll
CMD ["odoo", "--init=payroll", "--addons-path=/mnt/extra-addons,/usr/lib/python3/dist-packages/odoo/addons"]

