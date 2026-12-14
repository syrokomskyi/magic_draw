# Changelog

All notable changes to the project `MagicDraw` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Restored `ManaPool` value semantics for construction, resizing, copying, and equality.
- Ignored aim tap effects until a tap-effect builder is installed.
- Packaged the sphere image asset with the library instead of requiring every application to duplicate it.
- Constrained the `material_ui` and `cupertino_ui` dependencies for publish validation.
- Removed aim and path effects from bloc state after their visual lifetimes, preventing unbounded accumulation.
- Fixed rapid aim taps so each pending position is materialized once.
- Stopped mutating process-global Equatable configuration when constructing `MagicDraw`.
- Implemented the documented exclusive upper bound of `randomIntRange`.

## 0.1.6

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.1.5

- Improved CI.
- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, added a link to [CodeTriangle](https://codetriage.com), added a quality code badge, replaced badges with supported platforms to <https://badgen.net/pub>, updated a curated list, provided emojis to some sections, etc.
- Upgraded dependencies.

## 0.1.4

- Added badges and enhanced screenshot representation in `README`.

## 0.1.3

- Provided CI.

## 0.1.2

- Removed an unused dependency.

## 0.1.1

- Added a screenshot for pub.dev.

## 0.1.0

- Initial release.
