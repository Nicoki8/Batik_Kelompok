import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static final ids = ValueNotifier<Set<int>>({});

  static Future<void> muat() async {
    final prefs = await SharedPreferences.getInstance();
    ids.value = (prefs.getStringList('favorit') ?? []).map(int.parse).toSet();
  }

  static Future<void> toggle(int id) async {
    final baru = {...ids.value};
    if (!baru.remove(id)) baru.add(id);
    ids.value = baru;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorit', baru.map((e) => '$e').toList());
  }
}
