FROM ghcr.io/zammad/zammad:6.4.1-64

LABEL maintainer="ton.nom@example.com"
LABEL org.opencontainers.image.title="zammad-custom"
LABEL org.opencontainers.image.version="6.4.1-64"
LABEL org.opencontainers.image.description="Image optimisée de Zammad basée sur l'image officielle"
LABEL org.opencontainers.image.source="https://github.com/ton-org/zammad-docker"

# 🔐 Passer temporairement en root pour le nettoyage
USER root

RUN rm -rf /tmp/* /var/tmp/* \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /usr/share/doc /usr/share/man \
    && find /opt/zammad/tmp -type f -delete

# 🔐 Retour à l'utilisateur zammad
USER zammad