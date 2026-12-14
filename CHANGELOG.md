# Changelog

All notable changes to `dgcosenza/freshrss` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [1.31.0] - 2026-12-14

### Automated Daily Build
- Verified components: FreshRSS `1.31.0`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (64 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/freshrss@sha256:b2fd6a3ae99e162ec88af475c71dbfcd7bd853ff4a653bd33298060f81caaf3e` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
