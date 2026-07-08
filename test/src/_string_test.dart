import 'package:dart_foundation/src/_string.dart';
import 'package:test/test.dart';

void main() {
  group('StringX', () {
    group('digitsOnly', () {
      test('removes all non-digit characters', () {
        final result = 'abc123def456'.digitsOnly();
        expect(result, '123456');
      });

      test('returns empty string when no digits present', () {
        final result = 'abcdef'.digitsOnly();
        expect(result, '');
      });

      test('preserves all digits when only digits present', () {
        final result = '123456'.digitsOnly();
        expect(result, '123456');
      });

      test('handles mixed characters with spaces and symbols', () {
        final result = 'Phone: (555) 123-4567!'.digitsOnly();
        expect(result, '5551234567');
      });

      test('handles empty string', () {
        final result = ''.digitsOnly();
        expect(result, '');
      });

      test('handles special characters and unicode', () {
        final result = r'€100.50 + $25.75 = £126.25'.digitsOnly();
        expect(result, '10050257512625');
      });
    });

    group('capitalize', () {
      test('capitalizes first letter and lowercases rest', () {
        final result = 'hello'.capitalize();
        expect(result, 'Hello');
      });

      test('handles all uppercase string', () {
        final result = 'HELLO'.capitalize();
        expect(result, 'Hello');
      });

      test('handles all lowercase string', () {
        final result = 'hello'.capitalize();
        expect(result, 'Hello');
      });

      test('handles mixed case string', () {
        final result = 'hELLo WoRLD'.capitalize();
        expect(result, 'Hello world');
      });

      test('handles single character', () {
        final result = 'a'.capitalize();
        expect(result, 'A');
      });

      test('handles string starting with number', () {
        final result = '123abc'.capitalize();
        expect(result, '123abc');
      });

      test('preserves whitespace after first character', () {
        final result = 'hello   WORLD'.capitalize();
        expect(result, 'Hello   world');
      });
    });

    group('containsCaseInsensitive', () {
      test('finds substring with different case', () {
        final result = 'Hello World'.containsCaseInsensitive('HELLO');
        expect(result, true);
      });

      test('finds substring with same case', () {
        final result = 'Hello World'.containsCaseInsensitive('Hello');
        expect(result, true);
      });

      test('finds substring with mixed case', () {
        final result = 'Hello World'.containsCaseInsensitive('hElLo');
        expect(result, true);
      });

      test('returns false when substring not present', () {
        final result = 'Hello World'.containsCaseInsensitive('goodbye');
        expect(result, false);
      });

      test('finds substring in middle of string', () {
        final result = 'The quick brown fox'.containsCaseInsensitive('QUICK');
        expect(result, true);
      });

      test('handles empty substring', () {
        final result = 'Hello World'.containsCaseInsensitive('');
        expect(result, true);
      });

      test('handles empty source string', () {
        final result = ''.containsCaseInsensitive('hello');
        expect(result, false);
      });

      test('handles both strings empty', () {
        final result = ''.containsCaseInsensitive('');
        expect(result, true);
      });

      test('handles special characters', () {
        final result = 'Hello@World.com'.containsCaseInsensitive('@WORLD');
        expect(result, true);
      });

      test('handles partial matches', () {
        final result = 'Testing 123'.containsCaseInsensitive('ING 1');
        expect(result, true);
      });
    });
  });
}
