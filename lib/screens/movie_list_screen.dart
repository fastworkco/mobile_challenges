import 'package:flutter/material.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({Key? key}) : super(key: key);

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  // Sample movie data
  final List<Map<String, String>> _sampleMovies = [
    {
      'title': 'The Shawshank Redemption',
    },
    {
      'title': 'The Godfather',
    },
    {
      'title': 'The Dark Knight',
    },
    {
      'title': 'Pulp Fiction',
    },
    {
      'title': 'Schindler\'s List',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Column(
      children: _sampleMovies.map((movie) => _buildMovieItem(movie['title']!)).toList(),
    );
  }
  
  Widget _buildMovieItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18
            ),
          ),
        ],
      ),
    );
  }
}
