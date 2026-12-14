# syntax=docker/dockerfile:1.7

ARG PHP_BASE=php:8.4.28-apache-trixie@sha256:95c1a1dfaaffef4bcfee563838c50620457a3c00196c4bf5ddb66934d707fea2
ARG FRESHRSS_VERSION=1.31.0

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/freshrss-docker"

# ---- Stage 1: fetch FreshRSS release source --------------------------------
FROM ${PHP_BASE} AS source

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG FRESHRSS_VERSION
ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates git; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "${FRESHRSS_VERSION}" https://github.com/FreshRSS/FreshRSS.git /var/www/FreshRSS; \
    sed -ri "\#disable_update#s#^.*#\t'disable_update' => true,#" /var/www/FreshRSS/config.default.php; \
    install -d /opt/notices; \
    install -m 0644 /var/www/FreshRSS/LICENSE.txt /opt/notices/LICENSE.txt; \
    rm -rf /var/www/FreshRSS/.git /var/www/FreshRSS/tests /var/www/FreshRSS/Docker

# ---- Stage 2: hardened, rootless PHP 8.4 + Apache runtime ------------------
FROM ${PHP_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends ca-certificates curl tini tzdata; \
    savedAptMark="$(apt-mark showmanual)"; \
    apt-get install -y --no-install-recommends \
        libgmp-dev \
        libicu-dev \
        libpq-dev \
        libzip-dev; \
    docker-php-ext-install -j"$(nproc)" \
        gmp \
        intl \
        opcache \
        pdo_mysql \
        pdo_pgsql \
        zip; \
    apt-mark auto '.*' >/dev/null; \
    printf '%s\n' "${savedAptMark}" | xargs -r apt-mark manual >/dev/null; \
    extdir="$(php -r 'echo ini_get("extension_dir");')"; \
    ldd "${extdir}"/*.so \
        | awk '/=>/ { so = $(NF-1); if (index(so, "/usr/local/") == 1) { next }; gsub("^/(usr/)?", "", so); print so }' \
        | sort -u \
        | xargs -r dpkg-query -S \
        | cut -d: -f1 \
        | sort -u \
        | xargs -rt apt-mark manual; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    a2enmod deflate expires headers remoteip rewrite; \
    sed -ri 's/^Listen 80$/Listen 8080/' /etc/apache2/ports.conf; \
    install -d -o www-data -g www-data -m 0750 /tmp/apache2

COPY --from=source /var/www/FreshRSS/ /var/www/FreshRSS/
COPY --from=source /opt/notices/ /usr/share/doc/freshrss-notices/
COPY freshrss.conf /etc/apache2/sites-available/000-default.conf
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN set -eux; \
    chown -R www-data:www-data /var/www/FreshRSS/data /var/www/FreshRSS/extensions; \
    php --version

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG FRESHRSS_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC \
    APACHE_RUN_DIR=/tmp/apache2 \
    APACHE_PID_FILE=/tmp/apache2/apache2.pid \
    APACHE_LOCK_DIR=/tmp/apache2/lock \
    FRESHRSS_CRON_INTERVAL=1800

WORKDIR /var/www/FreshRSS
VOLUME ["/var/www/FreshRSS/data", "/var/www/FreshRSS/extensions"]
EXPOSE 8080/tcp

USER www-data

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/i/"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
CMD ["apache2-foreground"]

LABEL org.opencontainers.image.title="FreshRSS (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch FreshRSS RSS and Atom feed aggregator built from official source on Debian 13 (trixie-slim) with PHP 8.4 and Apache, maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/freshrss" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${FRESHRSS_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="AGPL-3.0-or-later AND MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="php:8.4-apache-trixie" \
      io.github.dgcosenza.freshrss.upstream_version="${FRESHRSS_VERSION}"
