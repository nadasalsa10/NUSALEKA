import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nusaleka/data/legend_data.dart';
import 'package:nusaleka/models/legend.dart';

/// Menyimpan daftar legenda favorit dan menyimpannya di perangkat
/// memakai SharedPreferences.
class FavoriteProvider extends ChangeNotifier {
  // Menyimpan id legenda yang difavoritkan
  final List<String> _favoriteIds = [];

  FavoriteProvider() {
    loadFavorites();
  }

  // Daftar legenda favorit (urut sesuai waktu disimpan)
  List<Legend> get favorites {
    final List<Legend> result = [];
    for (final id in _favoriteIds) {
      for (final legend in legendList) {
        if (legend.id == id) {
          result.add(legend);
        }
      }
    }
    return result;
  }

  // Mengecek apakah legenda sudah difavoritkan
  bool isFavorite(String id) {
    return _favoriteIds.contains(id);
  }

  // Menambah ke favorit kalau belum ada, menghapus kalau sudah ada
  Future<void> toggleFavorite(Legend legend) async {
    if (_favoriteIds.contains(legend.id)) {
      _favoriteIds.remove(legend.id);
    } else {
      _favoriteIds.add(legend.id);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorite_ids', _favoriteIds);
  }

  // Membaca favorit yang tersimpan saat aplikasi dibuka
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favorite_ids') ?? [];
    _favoriteIds.addAll(saved);
    notifyListeners();
  }
}