extension ComparableMapX<K extends Comparable, V> on Map<K, V> {
  Map<K, V> sortByKeys([int Function(K a, K b)? compare]) {
    return Map.fromEntries(
      entries.toList()..sort((a, b) {
        return compare == null ? a.key.compareTo(b.key) : compare(a.key, b.key);
      }),
    );
  }
}

extension ComparableMapX2<K, V extends Comparable> on Map<K, V> {
  Map<K, V> sortByValues([int Function(V a, V b)? compare]) {
    return Map.fromEntries(
      entries.toList()..sort((a, b) {
        return compare == null ? a.value.compareTo(b.value) : compare(a.value, b.value);
      }),
    );
  }
}

extension MapX<K, V> on Map<K, V> {
  Map<K2, V2> mapNotNull<K2, V2>(MapEntry<K2, V2>? Function(K key, V value) convert) {
    final converted = <K2, V2>{};
    for (final entry in entries) {
      final convertedEntry = convert(entry.key, entry.value);
      if (convertedEntry != null) {
        converted[convertedEntry.key] = convertedEntry.value;
      }
    }
    return converted;
  }

  Map<K2, V2> mapIndexed<K2, V2>(MapEntry<K2, V2> Function(int index, K key, V value) convert) {
    final converted = <K2, V2>{};
    var index = 0;
    for (final entry in entries) {
      final convertedEntry = convert(index, entry.key, entry.value);
      converted[convertedEntry.key] = convertedEntry.value;
      index++;
    }
    return converted;
  }

  /// Fills any missing keys (determined by [keys]) with the result of [fill].
  Map<K, V> fillWith(Iterable<K> keys, {required V Function(K key) fill}) {
    Iterable<MapEntry<K, V>> entries() sync* {
      for (final k in keys) {
        final value = this[k] ?? fill(k);
        yield MapEntry(k, value);
      }
    }

    return Map.fromEntries(entries());
  }

  Map<K, V2> mapValues<V2>(V2 Function(V value) convert) {
    return map((key, value) => MapEntry(key, convert(value)));
  }

  Future<Map<K, V2>> mapValuesAsync<V2>(Future<V2> Function(V value) convert) async {
    final converted = <K, V2>{};
    for (final entry in entries) {
      converted[entry.key] = await convert(entry.value);
    }
    return converted;
  }

  Map<K2, V> mapKeys<K2>(K2 Function(K key) convert) {
    return map((key, value) => MapEntry(convert(key), value));
  }

  Future<Map<K2, V2>> mapAsync<K2, V2>(
    Future<MapEntry<K2, V2>> Function(K key, V value) convert,
  ) async {
    final converted = <K2, V2>{};
    for (final entry in entries) {
      final convertedEntry = await convert(entry.key, entry.value);
      converted[convertedEntry.key] = convertedEntry.value;
    }
    return converted;
  }
}

extension MapEntryX<K, V> on MapEntry<K, V> {
  MapEntry<K, V2> mapValue<V2>(V2 Function(V value) convert) {
    return MapEntry(key, convert(value));
  }

  MapEntry<K2, V> mapKey<K2>(K2 Function(K key) convert) {
    return MapEntry(convert(key), value);
  }
}

extension ListMapEntryX<K, V> on Iterable<MapEntry<K, V>> {
  List<MapEntry<K, V2>> mapValues<V2>(V2 Function(V value) convert) {
    return map((e) => e.mapValue((value) => convert(value))).toList();
  }

  List<MapEntry<K2, V>> mapKeys<K2>(K2 Function(K key) convert) {
    return map((e) => e.mapKey((key) => convert(key))).toList();
  }
}

class $Map {
  static Map<K, V> empty<K, V>() {
    return <K, V>{};
  }
}
