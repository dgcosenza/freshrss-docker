# FreshRSS for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/freshrss-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/freshrss-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/freshrss-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/freshrss-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/freshrss-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/freshrss-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/freshrss-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18143/badge)](https://www.bestpractices.dev/projects/18143)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffreshrss%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffreshrss%2Fsupply-chain.json)](https://github.com/dgcosenza/freshrss-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffreshrss%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/freshrss-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/freshrss-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/freshrss-docker?label=version&logo=github)](https://github.com/dgcosenza/freshrss-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/freshrss-docker?label=released&logo=github)](https://github.com/dgcosenza/freshrss-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/freshrss-docker?logo=github)](https://github.com/dgcosenza/freshrss-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/freshrss?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/freshrss)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/freshrss/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/freshrss)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/pkgs/container/freshrss)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/freshrss-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-AGPL--3.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/FreshRSS/FreshRSS/blob/edge/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/freshrss-docker?logo=github)](https://github.com/dgcosenza/freshrss-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [FreshRSS](https://freshrss.org/) — lightweight self-hosted RSS/Atom feed aggregator on PHP 8.4 + Apache with SQLite, PostgreSQL, and MariaDB drivers. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/freshrss`](https://hub.docker.com/r/dgcosenza/freshrss)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/freshrss`](https://github.com/dgcosenza/freshrss-docker/pkgs/container/freshrss) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/freshrss`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/freshrss-docker`](https://github.com/dgcosenza/freshrss-docker)
- **Upstream Application:** [`FreshRSS/FreshRSS`](https://freshrss.org/) (`AGPL-3.0-or-later`)

---

## Overview

`dgcosenza/freshrss` builds official tagged releases of FreshRSS on Debian 13 + PHP 8.4 Apache for `linux/amd64` and `linux/arm64`:

- **Rootless & read-only rootfs ready:** Runs as `USER www-data` (`33:33`) on port `8080` under `tini`, verified with `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Rootless feed refresh loop:** Periodic `actualize_script.php` execution controlled via `FRESHRSS_CRON_INTERVAL` (no root `cron` daemon required).
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| FreshRSS | `1.31.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 201.2 MB, arm64: 193.7 MB` |
| Last verified build (UTC) | `2026-12-25` |
| Published multi-arch digest | `dgcosenza/freshrss@sha256:0dadbc4ae4c975281a2d205fbe2adecc7b18b09694278d9fb2cafb1e5f781f14` |
| GHCR mirror | `ghcr.io/dgcosenza/freshrss@sha256:0dadbc4ae4c975281a2d205fbe2adecc7b18b09694278d9fb2cafb1e5f781f14` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/freshrss@sha256:0dadbc4ae4c975281a2d205fbe2adecc7b18b09694278d9fb2cafb1e5f781f14` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (92 upstream-unfixed) |

**Recent upstream changes:**
- [Milestone](https://github.com/FreshRSS/FreshRSS/milestones/1.31.1)
- This is a large security and bug-oriented release complementing the previous 1.31.0 🎄
- Our rolling-release channel (*edge*) is still recommended for faster security patches.
- Feature highlights✨:
- New feed kind to track plain-text file changes, diffing against previous content, with an extension for better diff algorithm

Currently tracked upstream-unfixed findings (no fix released): `CVE-2013-7445`, `CVE-2019-19449`, `CVE-2019-19814`, `CVE-2021-3847`, `CVE-2021-3864`, `CVE-2024-21803`, `CVE-2024-58015`, `CVE-2025-69720`, `CVE-2026-0004`, `CVE-2026-113351` (+82 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/freshrss`), **GHCR** (`ghcr.io/dgcosenza/freshrss`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/freshrss`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/freshrss-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `1.31.0-20261214`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `1.31.0`) | Moving | Latest Debian 13 rebuild of that FreshRSS release. |
| `1` | Moving | Latest verified FreshRSS 1.x build. |
| `latest` | Moving | Latest verified FreshRSS build. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays — see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/freshrss:1.31.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/freshrss:1.31.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/freshrss:1.31.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (`/i/` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (`/i/` under `--read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

```bash
docker run -d --name freshrss \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:uid=33,gid=33,mode=1777,size=64m \
  -v freshrss_data:/var/www/FreshRSS/data \
  -v freshrss_extensions:/var/www/FreshRSS/extensions \
  -p 127.0.0.1:8080:8080 \
  dgcosenza/freshrss:latest
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/freshrss-docker/blob/main/docker-compose.example.yml) for a hardened compose configuration.

---

## Configuration

### Ports & Volumes

| Resource | Details | Purpose |
| --- | --- | --- |
| `8080/tcp` | HTTP Web UI | FreshRSS web interface & Fever/Google Reader API |
| `/var/www/FreshRSS/data` | Owner `www-data:www-data` (`33:33`) | Configuration, SQLite DB, user data, and favicons |
| `/var/www/FreshRSS/extensions` | Owner `www-data:www-data` (`33:33`) | Custom FreshRSS extensions |

### Environment Variables

| Variable | Default | Description |
| --- | --- | --- |
| `FRESHRSS_CRON_INTERVAL` | `1800` | Feed actualization interval in seconds (`0` disables background loop) |
| `TZ` | `UTC` | Timezone |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/i/"]
```

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/freshrss-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/freshrss:latest

gh attestation verify oci://ghcr.io/dgcosenza/freshrss:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/freshrss-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/freshrss-docker.git
cd freshrss-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/freshrss:local \
  .

./tests/smoke.sh dgcosenza/freshrss:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/freshrss-docker/blob/main/LICENSE) — copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application (FreshRSS):** `AGPL-3.0-or-later` — see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/freshrss-docker/blob/main/THIRD-PARTY-NOTICES.md) and [upstream license](https://github.com/FreshRSS/FreshRSS/blob/edge/LICENSE).
