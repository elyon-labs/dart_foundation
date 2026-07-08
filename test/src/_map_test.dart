import 'package:dart_foundation/src/_map.dart';
import 'package:test/test.dart';

void main() {
  group('ComparableMapX', () {
    group('sortByKeys', () {
      test('sorts the map by keys in natural order', () {
        final map = <String, int>{'b': 2, 'a': 1, 'c': 3};
        final sorted = map.sortByKeys();
        expect(sorted.keys.toList(), ['a', 'b', 'c']);
      });

      test('sorts the map by keys using custom comparator', () {
        final map = <String, int>{'b': 2, 'a': 1, 'c': 3};
        final sorted = map.sortByKeys((a, b) => b.compareTo(a));
        expect(sorted.keys.toList(), ['c', 'b', 'a']);
      });
    });
  });

  group('ComparableMapX2', () {
    group('sortByValues', () {
      test('sorts the map by values in natural order', () {
        final map = <String, int>{'b': 2, 'a': 1, 'c': 3};
        final sorted = map.sortByValues();
        expect(sorted.values.toList(), [1, 2, 3]);
      });

      test('sorts the map by values using custom comparator', () {
        final map = <String, int>{'b': 2, 'a': 1, 'c': 3};
        final sorted = map.sortByValues((a, b) => b.compareTo(a));
        expect(sorted.values.toList(), [3, 2, 1]);
      });
    });
  });

  group('MapX', () {
    group('mapNotNull', () {
      test('maps and filters out null values', () {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = map.mapNotNull((key, value) {
          if (value == 2) {
            return MapEntry(key, value * 2);
          }
          return null;
        });
        expect(result, {'b': 4});
      });
    });

    group('mapIndexed', () {
      test('maps with index', () {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = map.mapIndexed((index, key, value) {
          return MapEntry('$key-$index', value * 2);
        });
        expect(result, {'a-0': 2, 'b-1': 4, 'c-2': 6});
      });
    });

    group('fillWith', () {
      test('fills missing keys with provided function', () {
        final map = <String, int>{'a': 1, 'c': 3};
        final keys = ['a', 'b', 'c', 'd'];
        final result = map.fillWith(keys, fill: (key) => key.length);
        expect(result, {'a': 1, 'b': 1, 'c': 3, 'd': 1});
      });
    });

    group('mapValues', () {
      test('maps values', () {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = map.mapValues((value) => value * 2);
        expect(result, {'a': 2, 'b': 4, 'c': 6});
      });
    });

    group('mapValuesAsync', () {
      test('maps values asynchronously', () async {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = await map.mapValuesAsync((value) async {
          await Future.delayed(Duration(milliseconds: 100));
          return value * 2;
        });
        expect(result, {'a': 2, 'b': 4, 'c': 6});
      });
    });

    group('mapKeys', () {
      test('maps keys', () {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = map.mapKeys((key) => key.toUpperCase());
        expect(result, {'A': 1, 'B': 2, 'C': 3});
      });
    });

    group('mapAsync', () {
      test('maps both keys and values asynchronously', () async {
        final map = <String, int>{'a': 1, 'b': 2, 'c': 3};
        final result = await map.mapAsync((key, value) async {
          await Future.delayed(Duration(milliseconds: 10));
          return MapEntry(key.toUpperCase(), value * 2);
        });
        expect(result, {'A': 2, 'B': 4, 'C': 6});
      });

      test('handles empty map', () async {
        final map = <String, int>{};
        final result = await map.mapAsync((key, value) async {
          return MapEntry(key, value);
        });
        expect(result, {});
      });

      test('handles complex transformations', () async {
        final map = <int, String>{1: 'one', 2: 'two', 3: 'three'};
        final result = await map.mapAsync((key, value) async {
          await Future.delayed(Duration(milliseconds: key * 10));
          return MapEntry(value, key * 10);
        });
        expect(result, {'one': 10, 'two': 20, 'three': 30});
      });
    });
  });

  group('MapEntryX', () {
    group('mapValue', () {
      test('maps the value of a MapEntry', () {
        const entry = MapEntry('key', 10);
        final result = entry.mapValue((value) => value * 2);
        expect(result.key, 'key');
        expect(result.value, 20);
      });

      test('transforms value type', () {
        const entry = MapEntry('name', 42);
        final result = entry.mapValue((value) => value.toString());
        expect(result.key, 'name');
        expect(result.value, '42');
      });
    });

    group('mapKey', () {
      test('maps the key of a MapEntry', () {
        const entry = MapEntry('key', 10);
        final result = entry.mapKey((key) => key.toUpperCase());
        expect(result.key, 'KEY');
        expect(result.value, 10);
      });

      test('transforms key type', () {
        const entry = MapEntry(42, 'value');
        final result = entry.mapKey((key) => key.toString());
        expect(result.key, '42');
        expect(result.value, 'value');
      });
    });
  });

  group('ListMapEntryX', () {
    group('mapValues', () {
      test('maps values in a list of MapEntries', () {
        final entries = [MapEntry('a', 1), MapEntry('b', 2), MapEntry('c', 3)];
        final result = entries.mapValues((value) => value * 2);
        expect(result[0].key, 'a');
        expect(result[0].value, 2);
        expect(result[1].key, 'b');
        expect(result[1].value, 4);
        expect(result[2].key, 'c');
        expect(result[2].value, 6);
      });

      test('handles empty list', () {
        final entries = <MapEntry<String, int>>[];
        final result = entries.mapValues((value) => value * 2);
        expect(result, []);
      });
    });

    group('mapKeys', () {
      test('maps keys in a list of MapEntries', () {
        final entries = [MapEntry('a', 1), MapEntry('b', 2), MapEntry('c', 3)];
        final result = entries.mapKeys((key) => key.toUpperCase());
        expect(result[0].key, 'A');
        expect(result[0].value, 1);
        expect(result[1].key, 'B');
        expect(result[1].value, 2);
        expect(result[2].key, 'C');
        expect(result[2].value, 3);
      });

      test('handles empty list', () {
        final entries = <MapEntry<String, int>>[];
        final result = entries.mapKeys((key) => key.toUpperCase());
        expect(result, []);
      });
    });
  });

  group('\$Map', () {
    test('empty creates an empty map', () {
      final map = $Map.empty<String, int>();
      expect(map, {});
      expect(map, isA<Map<String, int>>());
    });

    test('empty creates typed empty map', () {
      final stringIntMap = $Map.empty<String, int>();
      final intStringMap = $Map.empty<int, String>();

      expect(stringIntMap, isA<Map<String, int>>());
      expect(intStringMap, isA<Map<int, String>>());
      expect(stringIntMap.isEmpty, true);
      expect(intStringMap.isEmpty, true);
    });
  });
}
