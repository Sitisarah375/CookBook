import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String favoriteKey = 'favorite_recipes';

  // Mengambil daftar ID resep favorit
  static Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(favoriteKey)
            ?.map((id) => int.parse(id))
            .toList() ??
        [];
  }

  // Menambahkan atau menghapus favorit
  static Future<void> toggleFavorite(int recipeId) async {
    final prefs = await SharedPreferences.getInstance();

    final favorites = await getFavorites();

    if (favorites.contains(recipeId)) {
      favorites.remove(recipeId);
    } else {
      favorites.add(recipeId);
    }

    await prefs.setStringList(
      favoriteKey,
      favorites.map((id) => id.toString()).toList(),
    );
  }

  // Mengecek apakah resep sudah menjadi favorit
  static Future<bool> isFavorite(int recipeId) async {
    final favorites = await getFavorites();
    return favorites.contains(recipeId);
  }
}
