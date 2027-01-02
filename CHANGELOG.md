# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

- Dependency updates
  - Upgrade the `argo-cd` chart from `10.20.14` to `10.21.1`.

- Dependency updates
  - Upgrade `jenkins-shared-library` from `1.3.0` to `2.1.1`.

### Fixed

## [1.6.1] - 2026-12-28

### Changed

- Dependency updates
  - Upgrade the `argo-cd` chart from `10.20.13` to `10.20.14`.
  - Upgrade `jenkins-shared-library` from `1.2.0` to `1.3.0`.

### Removed

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Removed github actions

## [1.6.0] - 2026-12-24

Upgrade Argo CD from v3.5.7 to v3.6.7

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Upgrade the upstream `argo-cd` chart from `10.11.7` to `10.20.13`. This upgrades Argo CD from `v3.5.7` to `v3.6.7` and its Helm from `4.2.1` to `4.3.3`. Applications with `ServerSideApply=true` now use Server-Side Diff. **Manual step on each cluster:** the chart no longer has the `argocd-notifications-controller` ClusterRole and ClusterRoleBinding. Automatic prune is off, so delete these two objects after the sync.

## [1.5.0] - 2026-12-24

Upgrade Argo CD from v3.4.6 to v3.5.7

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Replace the `null` overrides in `configs.cm` with empty values, and remove the `null` overrides from `configs.rbac`. Helm 4 can ignore a `null` and render the chart default. The `argocd-rbac-cm` ConfigMap now contains the chart defaults, which are the same as the Argo CD defaults.
  - Upgrade the upstream `argo-cd` chart from `10.2.2` to `10.11.7`. This upgrades Argo CD from `v3.4.6` to `v3.5.7` and Redis from `8.2.3` to `8.6.4`. Argo CD now renders all charts with Helm `4.2.1` instead of `3.19.4`, so some Applications can become `OutOfSync` one time.

## [1.4.0] - 2026-12-24

Upgrade Argo CD from v3.3.9 to v3.4.6

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Upgrade the upstream `argo-cd` chart from `9.5.11` to `10.2.2`. This upgrades Argo CD from `v3.3.9` to `v3.4.6` and the Redis HAProxy from `3.0.8` to `3.3.10`. An Application now shows `Missing` health only when all of its resources are missing.

## [1.3.0] - 2026-12-24

Upgrade Argo CD from v3.2.6 to v3.3.9

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Upgrade the upstream `argo-cd` chart from `9.3.7` to `9.5.11`. This upgrades Argo CD from `v3.2.6` to `v3.3.9` and Redis from `8.2.2` to `8.2.3`. The ApplicationSet CRD is now too large for client-side apply, so the Argo CD Application must keep `ServerSideApply=true`.

## [1.2.0] - 2026-12-24

Upgrade `argocd` from 3.1.8 to 3.2.6

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Remove our `ARGOCD_GRPC_MAX_SIZE_MB` variable from the repo-server. The new upstream chart sets it from the same ConfigMap key, and a duplicate stops the Argo CD comparison.
  - Remove the 20 `null` overrides from `configs.cm` and `configs.params`. The new upstream chart renders them as the text `<nil>`.
  - Set the Redis HAProxy rollout to `maxSurge: 0` and `maxUnavailable: 1`. Each pod needs its own worker, so an update could not start a new pod before it removed an old one.
  - Upgrade the upstream `argo-cd` chart from `8.6.4` to `9.3.7`. This upgrades Argo CD from `v3.1.8` to `v3.2.6` and Redis from `7.2.11` to `8.2.2`. **Manual step on each cluster:** the `argocd-redis-ha-haproxy` Deployment has a new immutable selector. After the first sync fails, delete the Deployment with `--cascade=orphan`, sync again, then scale the old ReplicaSet down one pod at a time.

## [1.1.0] - 2026-12-23

Upgrade `argocd` from 3.0.0 to 3.1.8

### Added

- [DEVSECOPS-254](https://raulstechtips.atlassian.net/browse/DEVSECOPS-254)
  - Add dev overrides

### Changed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Keep the Kubernetes API token out of the Redis HAProxy pods. The new upstream chart mounts it by default.
  - Upgrade the upstream `argo-cd` chart from `8.0.1` to `8.6.4`. This upgrades Argo CD from `v3.0.0` to `v3.1.8`, Redis from `7.2.8` to `7.2.11` and HAProxy from `3.0.7` to `3.0.8`. The Redis and HAProxy images now come from `ecr-public.aws.com`.

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Upgrade `jenkins-shared-library` from `1.1.0` to `1.2.0`.

- Hotfix: Upgrade `jenkins-shared-library` from `1.0.0` to `1.1.0`.

### Removed

- [DEVSECOPS-246](https://raulstechtips.atlassian.net/browse/DEVSECOPS-246)
  - Remove `appVersion` from `charts/Chart.yaml`. The upstream chart version sets the Argo CD version.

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

[Unreleased]: https://github.com/raulstechtips/argocd/compare/1.6.1...HEAD
[1.6.1]: https://github.com/raulstechtips/argocd/compare/1.6.0...1.6.1
[1.6.0]: https://github.com/raulstechtips/argocd/compare/1.5.0...1.6.0
[1.5.0]: https://github.com/raulstechtips/argocd/compare/1.4.0...1.5.0
[1.4.0]: https://github.com/raulstechtips/argocd/compare/1.3.0...1.4.0
[1.3.0]: https://github.com/raulstechtips/argocd/compare/1.2.0...1.3.0
[1.2.0]: https://github.com/raulstechtips/argocd/compare/1.1.0...1.2.0
[1.1.0]: https://github.com/raulstechtips/argocd/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/raulstechtips/argocd/compare/0.1.0...1.0.0
[0.1.0]: https://github.com/raulstechtips/argocd/releases/tag/0.1.0
