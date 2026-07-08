import 'package:rxdart/rxdart.dart';

extension ValueStreamX<T> on ValueStream<T> {
  Future<T> nextValue() async {
    if (hasValue) return Future.value(value);
    return await first;
  }

  Future<T> nextValueWhere(bool Function(T) test) async {
    if (hasValue && test(value)) return Future.value(value);
    return await firstWhere(test);
  }
}
