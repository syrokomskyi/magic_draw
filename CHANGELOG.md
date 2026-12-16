# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `flutter_animate` `^4.5.2`, `material_ui` `^1.14.0`.
- Removed unused direct development dependencies: `test`.
- Modernized non-null collection filtering with Dart null-aware elements.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifact to 1.0.0 as part of the same fleet-wide reset.
- Packaged the sphere image asset with the library instead of requiring every application to duplicate it.
- Excluded the large GitHub README animation from the published archive; the smaller pub.dev preview remains packaged.
- Constrained the `material_ui` and `cupertino_ui` dependencies for publish validation.

### Fixed

- Restored `ManaPool` value semantics for construction, resizing, copying, and equality.
- Aim tap effects are ignored until a tap-effect builder is installed.
- Aim and path effects are removed from BLoC state after their visual lifetimes, preventing unbounded accumulation.
- Rapid aim taps now materialize each pending position exactly once.
- Constructing `MagicDraw` no longer mutates process-global Equatable configuration.
- Implemented the documented exclusive upper bound of `randomIntRange`.

## 0.1.6

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.1.5

### Docs

- Iterated on README presentation, badges, curated links, and contribution guidance.

### CI/Infra

- Improved CI and upgraded dependencies.

## 0.1.4

### Docs

- Added badges and improved screenshot presentation.

## 0.1.3

### CI/Infra

- Added CI.

## 0.1.2

### CI/Infra

- Removed an unused dependency.

## 0.1.1

### Docs

- Added a screenshot for pub.dev.

## 0.1.0

### Added

- Initial release.
