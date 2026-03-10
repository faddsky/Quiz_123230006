import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailPage extends StatelessWidget {
  final MovieModel movie;
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Movie Details")), // [cite: 37]
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(movie.imgUrl, width: double.infinity, height: 350, fit: BoxFit.cover), // 
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${movie.title} (${movie.year})", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), // [cite: 38]
                  Text("Directed by ${movie.director}", style: const TextStyle(color: Colors.grey)), // [cite: 39]
                  const Divider(),
                  Text("Genre: ${movie.genre}"), // [cite: 43]
                  Text("Casts: ${movie.casts.join(', ')}"), // [cite: 43]
                  Text("Rating: ⭐ ${movie.rating}/10"), // [cite: 44]
                  const SizedBox(height: 10),
                  const Text("Synopsis:", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(movie.synopsis), // [cite: 40]
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async => await launchUrl(Uri.parse(movie.movieUrl)),
                      child: const Text("Go to Wikipedia"), // [cite: 45]
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}