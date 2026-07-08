import 'dart:async';

import 'package:oxidized/oxidized.dart';

extension OptionX<T extends Object> on Option<T> {
  Future<Result<R, Exception>> whenSome<R>(FutureOr<R> Function(T value) fn) async {
    if (isSome()) {
      final result = await fn(unwrap());
      return Ok(result);
    } else {
      return Err(Exception('Expected Some but got None'));
    }
  }
}
