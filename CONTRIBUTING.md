# Contributing

Thanks for taking the time to improve `dart_foundation`.

## Code of conduct

Participation in this project is covered by [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md). By contributing, you agree to follow it.

## Development setup

Install a recent Dart SDK that satisfies the package constraint in `pubspec.yaml`, then run:

```sh
dart pub get
```

## Local checks

Before opening a pull request, run:

```sh
dart format .
dart analyze --fatal-infos
dart test
dart pub publish --dry-run
```

The pull request workflow runs these checks on GitHub Actions. The stable Dart SDK job also validates coverage.

## Pull requests

- Keep changes focused and avoid unrelated refactors.
- Add or update tests for behavioral changes.
- Update `README.md` when public API usage changes.
- Update `CHANGELOG.md` for user-visible changes.
- Prefer small, composable helpers over broad abstractions.

## Public API guidelines

This package is intended to remain a small foundation layer. New APIs should be:

- General enough to be reused across applications.
- Easy to understand from their names and types.
- Covered by focused tests.
- Compatible with the package's supported Dart SDK range.

Breaking changes should be called out clearly in the changelog and released with an appropriate semantic version bump.

## Security reports

Do not report security vulnerabilities in public issues. Follow [SECURITY.md](SECURITY.md) instead.
