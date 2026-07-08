import 'package:dart_foundation/src/_option.dart';
import 'package:oxidized/oxidized.dart';
import 'package:test/test.dart';

void main() {
  group('OptionX', () {
    group('whenSome', () {
      test('executes callback when option is some', () {
        final option = Some(42);
        option.whenSome((value) {
          expect(value, 42);
        });
      });

      test('does not execute callback when option is none', () {
        final option = None<int>();
        option.whenSome((value) {
          fail('Callback should not be called');
        });
      });
    });
  });
}
