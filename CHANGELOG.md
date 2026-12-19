# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- [DEVSECOPS-254](https://raulstechtips.atlassian.net/browse/DEVSECOPS-254)
  - Add dev overrides

### Changed

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Upgrade `jenkins-shared-library` from `1.1.0` to `1.2.0`.

- Hotfix: Upgrade `jenkins-shared-library` from `1.0.0` to `1.1.0`.

### Fixed

## [1.0.0] - 2026-12-12

### Added

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
  - Add `activeProfile` (default `prod`, `global.activeProfile` wins). With `prod`, NetworkPolicies deny all traffic in the namespace except DNS egress, then allow only what each component needs: Traefik to the server on 8080, Argo CD components to the repo-server, the server, repo-server and application controller to Redis HAProxy, the API server for the server and the controllers, and public internet addresses for the repo-server and the applicationset controller.

### Changed

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
  - Set `argo-deploy-targets` and `argo-release-targets` in `project-pipeline-config.yaml`. When `argo-deploy` is on, a `main` build updates `argo/dev/argocd.yaml` in `cluster-config`; a release opens a `cluster-config` pull request for `argo/prod/argocd.yaml`. The library no longer uses `project-name` as a default target.

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
  - Turn off the upstream `argo-cd` and `redis-ha` NetworkPolicies and remove the two custom policies from `extraObjects`. They allowed all ingress to the server, ingress from all namespaces to the metrics and webhook ports, and all egress.
  - Turn off Dex. No login connector uses it.

- [DEVSECOPS-223](https://raulstechtips.atlassian.net/browse/DEVSECOPS-223)
  - Remove the envsubst CMP plugin: its templates, values, schema, tests and the repo-server `envFrom` Secrets it needed. Without the plugin Secrets, the repo-server could not start.
  - Publish the chart to GHCR instead of Harbor.

### Fixed

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
  - Rewrite the patch-number arithmetic in the GitHub Actions backup scripts so the strict Opengrep bash parser can read them. The Jenkins Opengrep scan failed with exit code 3 on these files.

## [0.1.0] - 2026-11-08

### Added

- [DEVSECOPS-54](https://raulstechtips.atlassian.net/browse/DEVSECOPS-54)
  - Move Argo CD out of [cluster-config](https://github.com/raulstechtips/cluster-config) into this standalone repo, which manages the Argo CD chart.

[Unreleased]: https://github.com/raulstechtips/argocd/compare/1.0.0...HEAD
[1.0.0]: https://github.com/raulstechtips/argocd/compare/0.1.0...1.0.0
[0.1.0]: https://github.com/raulstechtips/argocd/releases/tag/0.1.0
