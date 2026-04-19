import 'package:flutter/material.dart';
import '../services/favorites_manager.dart';
import '../views/favorites_view.dart';
import '../views/movie_details_view.dart';
import '../providers/show.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<MovieProvider>(context, listen: false).fetchMovies();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular Movies"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritesView()),
              );
              setState(() {});
            },
          ),
        ],
      ),
      body: Consumer<MovieProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.movies.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!provider.isLoading && provider.movies.isEmpty) {
            return const Center(child: Text("No movies found"));
          }

          // الحل هنا: GridView مباشر بدون ListView بداخلها
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // فيلمان في كل سطر
              childAspectRatio: 0.7, // لضبط تناسب الطول مع العرض
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: provider.movies.length,
            itemBuilder: (context, index) {
              final movie = provider.movies[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MovieDetailsView(movie: movie),
                    ),
                  );
                },
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Hero(
                          tag: movie.id.toString(), // تأكد أنه String هنا وفي صفحة التفاصيل
                          child: Image.network(
                            "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                movie.title,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (FavoritesManager.isFavorite(movie)) {
                                    FavoritesManager.remove(movie);
                                  } else {
                                    FavoritesManager.add(movie);
                                  }
                                });
                              },
                              child: Icon(
                                FavoritesManager.isFavorite(movie)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: FavoritesManager.isFavorite(movie)
                                    ? Colors.red
                                    : null,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}