import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../views/movie_details_view.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // مشان نقدر نكبس عالكرت GestureDetector 
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailsView(movie: movie),
          ),
        );
      },
      child: Card(
        elevation: 5,
        clipBehavior: Clip.antiAlias, //مشان الصورة تضل داخل الكرت
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded( // استخدمنا Expanded لتأخذ الصورة المساحة المتاحة وتترك مكاناً للنص
              child: Hero(
                tag: movie.id.toString(),
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                movie.title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}