import 'package:dart_foundation/src/_generic.dart';
import 'package:test/test.dart';

void main() {
  group('GenericX', () {
    group('let', () {
      test('applies function to the current object', () {
        final result = 5.let((value) => value * 2);
        expect(result, 10);
      });
    });
  });
}
