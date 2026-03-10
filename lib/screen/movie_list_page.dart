import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatefulWidget {
  final String username;
  const MovieListPage({super.key, required this.username});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  final Map<String, bool> _addedStatus = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Welcome, ${widget.username}!", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), // [cite: 29]
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: movieList.length,
                  itemBuilder: (context, index) {
                    final movie = movieList[index];
                    bool isAdded = _addedStatus[movie.title] ?? false;

                    return InkWell( // Memungkinkan seluruh item diklik [cite: 14]
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => MovieDetailPage(movie: movie))); // [cite: 14]
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(border: Border.all(color: Colors.black)), // Kotak luar [cite: 23]
                        child: Row(
                          children: [
                            Image.network(movie.imgUrl, width: 80, height: 100, fit: BoxFit.cover), // [cite: 13]
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${movie.title} (${movie.year})", style: const TextStyle(fontWeight: FontWeight.bold)), // [cite: 30]
                                  Text(movie.genre, style: const TextStyle(color: Colors.grey)), // [cite: 30]
                                  Row(children: [const Icon(Icons.star, color: Colors.orange, size: 16), Text(" ${movie.rating}/10")]), // [cite: 31]
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => setState(() => _addedStatus[movie.title] = !isAdded),
                              icon: Icon(
                                isAdded ? Icons.bookmark : Icons.bookmark_border,
                                color: isAdded ? Colors.yellow : Colors.black, // Berubah jadi KUNING [cite: 22]
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}