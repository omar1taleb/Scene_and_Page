import '../models/movie.dart';
class FavoritesManager {
  static List<Movie> favorites = [];

  static void add(Movie movie) {
    favorites.add(movie);
  }

  static void remove(Movie movie) {
    favorites.remove(movie);
 // تحديث الواجهة بعد الحذف
  }

  static bool isFavorite(Movie movie) {
    return favorites.contains(movie);
  }
}
