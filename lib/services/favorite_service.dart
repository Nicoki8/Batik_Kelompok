import 'package:flutter/foundation.dart';

class FavoriteService {
  static final ValueNotifier<Set<int>> ids = ValueNotifier<Set<int>>({});

  static void toggle(int id) {
    final current = Set<int>.from(ids.value);
    if (current.contains(id)) {
      current.remove(id);
    } else {
      current.add(id);
    }
    ids.value = current;
  }
}