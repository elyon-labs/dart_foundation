# dart_foundation

A small Dart foundation library with reusable primitives and extensions for common application code.

`dart_foundation` collects lightweight helpers for async state, maps, strings, RxDart value streams, `oxidized` options, and searchable models. The package is intentionally small and dependency-conscious so it can sit near the bottom of an application or package dependency graph.

## Features

- `Async<T>` state modeling with `Idle`, `Loading`, `Loaded`, and `Error` variants.
- `Map` and `MapEntry` transformation helpers, including async mapping and sorting.
- String helpers for digit extraction, capitalization, and case-insensitive matching.
- `Option<T>` helpers for working with `oxidized`.
- `ValueStream<T>` helpers for reading the current value or waiting for the next matching value.
- A simple `Searchable` mixin and list search extension.
- A generic `let` helper for scoped transformations.

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  dart_foundation: ^1.0.0
```

Then import the public library:

```dart
import 'package:dart_foundation/dart_foundation.dart';
```

## Usage

```dart
import 'package:dart_foundation/dart_foundation.dart';

void main() {
  final phone = '(555) 123-4567'.digitsOnly();
  print(phone); // 5551234567

  final sorted = {'b': 2, 'a': 1}.sortByKeys();
  print(sorted); // {a: 1, b: 2}

  final state = const Loaded('ready');
  final label = state.mapOr((value) => value.capitalize(), 'pending');
  print(label); // Ready
}
```

### Async state

```dart
Async<String> state = const Loading();

if (state.isLoading) {
  // Render loading UI.
}

state = const Loaded('done');
final value = state.valueOr('fallback');
```

### Searchable collections

```dart
class Contact with Searchable {
  Contact(this.name);

  final String name;

  @override
  String get searchKey => name;
}

final contacts = [Contact('Ada Lovelace'), Contact('Grace Hopper')];
final matches = contacts.search('ada');
```

## Development

This package uses the standard Dart toolchain.

```sh
dart pub get
dart format .
dart analyze --fatal-infos
dart test
dart pub publish --dry-run
```

Pull requests are expected to keep formatting, analysis, tests, and package validation passing. The CI workflow also enforces test coverage for the stable Dart SDK job.

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) for the local workflow, review expectations, and release notes guidance.

## Security

To report a vulnerability, follow the process in [SECURITY.md](SECURITY.md). Please do not open public issues for security-sensitive reports.

## License

`dart_foundation` is available under the [MIT License](LICENSE).
