#!/usr/bin/env bash
# Smoke test for dgcosenza/freshrss.
# Verifies rootless + read-only + cap_drop ALL execution (uid 33),
# /i/ healthcheck, and FreshRSS web interface response.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/freshrss:latest}}"
NAME="${NAME:-freshrss-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 33, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /var/www/FreshRSS/data:uid=33,gid=33,mode=0750 \
  --tmpfs /var/www/FreshRSS/extensions:uid=33,gid=33,mode=0750 \
  --tmpfs /tmp:uid=33,gid=33,mode=1777,size=64m \
  -e FRESHRSS_CRON_INTERVAL=0 \
  "$IMAGE"

for _ in $(seq 1 30); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  docker logs "$NAME"
  exit 1
fi
test "$(docker exec "$NAME" id -u)" = "33"

HTML="$(docker exec "$NAME" curl -fsSL http://127.0.0.1:8080/i/)"
grep -qi "FreshRSS" <<< "$HTML"
echo "Smoke test passed."
