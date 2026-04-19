import 'package:flutter/material.dart';
import '../services/favorites_manager.dart';
import 'movie_details_view.dart';

class FavoritesView extends StatefulWidget {
  const FavoritesView({super.key});

  @override
  State<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends State<FavoritesView> {
  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesManager.favorites;

    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),
      body: favorites.isEmpty
          ? Center(child: Text("No favorites added yet!"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final movie = favorites[index];

                return ListTile(
                  leading: Hero(
                    tag: movie.id.toString(), // التاج للطيران السلس
                    child: Image.network(
                      "https://image.tmdb.org/t/p/w200${movie.posterPath}",
                    ),
                  ),
                  title: Text(movie.title),
                  subtitle: Text(movie.overview),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDetailsView(movie: movie),
                      ),
                    );
                  },

                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        FavoritesManager.remove(movie);
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
