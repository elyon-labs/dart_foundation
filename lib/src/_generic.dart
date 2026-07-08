extension GenericX<T> on T {
  /// Applies the function [f] to the current object and returns the result.
  R let<R>(R Function(T) f) {
    return f(this);
  }
}
