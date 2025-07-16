import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieService {
  // TMDb API constants
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  
  // API key and token
  final String _accessToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI3ZTUyZjUzNjdlMGEzY2JhODZhYTA3MTc3OTA2MDIwMSIsIm5iZiI6MTczNDA1Njk2OS4wOTYsInN1YiI6IjY3NWI5YzA5ZjFiZjdhNjBkZmY5YzE5MyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.7HIaaELwE_YZI--6E3ndwkwMl0mqprOC-Qq66H77zdY';
  
  // Singleton pattern
  static final MovieService _instance = MovieService._internal();
  
  factory MovieService() {
    return _instance;
  }
  
  MovieService._internal();
  
  // Get request headers with authorization
  Map<String, String> _getHeaders() {
    return {
      'Authorization': 'Bearer $_accessToken',
      'accept': 'application/json',
    };
  }
  
  // Get popular movies
  Future<List<Movie>> getMovies() async {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/now_playing?language=en-US&page=1'),
        headers: _getHeaders(),
      );
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> moviesJson = data['results'];
        
        return moviesJson.map((json) {
          
          return Movie(
            id: json['id'],
            title: json['title'],
            thumbnail: json['poster_path'] != null ? '$_imageBaseUrl${json['poster_path']}' : '',
            rating: json['vote_average']?.toDouble() ?? 0.0,
          );
        }).toList();
      } else {
        throw Exception('Failed to load movies: ${response.statusCode}');
      }
  }

  // Get movie details by ID
  Future<MovieDetail> getMovieDetail(int id) async {
      final detailsResponse = await http.get(
        Uri.parse('$_baseUrl/movie/$id?language=en-US&append_to_response=credits'),
        headers: _getHeaders(),
      );
      
      if (detailsResponse.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(detailsResponse.body);
        
        
        // Extract cast information
        List<Cast> casts = [];
        if (data['credits'] != null && data['credits']['cast'] != null) {
          final castList = data['credits']['cast'] as List;
          casts = castList.take(10).map((castMember) => Cast(
            actorId: castMember['id'],
            actorName: castMember['name'],
            role: castMember['character'] ?? '',
          )).toList();
        }
        
        return MovieDetail(
          id: data['id'],
          title: data['title'],
          thumbnail: data['poster_path'] != null ? '$_imageBaseUrl${data['poster_path']}' : '',
          rating: data['vote_average']?.toDouble() ?? 0.0,
          sypnosis: data['overview'] ?? '',
          fullDescription: data['overview'] ?? '',  // TMDb doesn't have a separate full description
          casts: casts,
        );
      } else {
        throw Exception('Failed to load movie details: ${detailsResponse.statusCode}');
      }
  }
}
