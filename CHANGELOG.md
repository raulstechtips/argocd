# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

- Remove the envsubst CMP plugin: its templates, values, schema, tests and the repo-server `envFrom` Secrets it needed. Without the plugin Secrets, the repo-server could not start ([DEVSECOPS-223](https://raulstechtips.atlassian.net/browse/DEVSECOPS-223)).
- Publish the chart to GHCR instead of Harbor ([DEVSECOPS-223](https://raulstechtips.atlassian.net/browse/DEVSECOPS-223)).

### Fixed

## [0.1.0] - 2026-11-08

### Added

- Move Argo CD out of [cluster-config](https://github.com/raulstechtips/cluster-config) into this standalone repo, which manages the Argo CD chart ([DEVSECOPS-54](https://raulstechtips.atlassian.net/browse/DEVSECOPS-54)).

[Unreleased]: https://github.com/raulstechtips/argocd/compare/0.1.0...HEAD
[0.1.0]: https://github.com/raulstechtips/argocd/releases/tag/0.1.0
