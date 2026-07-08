import 'package:dart_foundation/src/_string.dart';

mixin Searchable {
  String get searchKey;
}

extension SearchableList<T extends Searchable> on List<T> {
  List<T> search(String query) {
    return where((element) => element.searchKey.containsCaseInsensitive(query)).toList();
  }
}
