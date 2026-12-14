#!/usr/bin/env bash
# Hardened rootless entrypoint for dgcosenza/freshrss.
# Runs Apache on port 8080 as www-data plus an optional rootless background
# feed actualization loop (no root cron daemon required).
set -Eeuo pipefail

mkdir -p \
  /tmp/apache2/lock \
  /var/www/FreshRSS/data/cache \
  /var/www/FreshRSS/data/favicons \
  /var/www/FreshRSS/data/tokens \
  /var/www/FreshRSS/data/users \
  /var/www/FreshRSS/data/PubSubHubbub

rm -f /tmp/apache2/apache2.pid

CRON_INTERVAL="${FRESHRSS_CRON_INTERVAL:-1800}"
if [[ "$CRON_INTERVAL" =~ ^[0-9]+$ ]] && [ "$CRON_INTERVAL" -gt 0 ]; then
  (
    while true; do
      sleep "$CRON_INTERVAL"
      php /var/www/FreshRSS/app/actualize_script.php >/dev/null 2>&1 || true
    done
  ) &
fi

exec "$@"
