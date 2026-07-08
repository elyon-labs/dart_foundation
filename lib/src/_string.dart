extension StringX on String {
  String digitsOnly() {
    return replaceAll(RegExp(r'\D'), '');
  }

  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  bool containsCaseInsensitive(String other) {
    return toLowerCase().contains(other.toLowerCase());
  }
}
