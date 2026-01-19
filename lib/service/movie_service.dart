import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class Movie {
  final String title;
  final int year;
  final double? rating;
  final List<String> genres;
  final List<String> actors;
  final String poster;
  final String description;

  Movie({
    required this.title,
    required this.year,
    this.rating,
    required this.genres,
    required this.actors,
    required this.poster,
    required this.description,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] as String,
      year: json['year'] as int,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
      genres: json['genres'] != null ? List<String>.from(json['genres'] as List) : [],
      actors: json['actors'] != null ? List<String>.from(json['actors'] as List) : [],
      poster: json['poster'] as String,
      description: json['description'] as String,
    );
  }
}

class MovieService {
  Future<List<Movie>> loadLocalMovies() async {
    final data = await rootBundle.loadString('assets/data/movies.json');
    final List<dynamic> jsonList = json.decode(data);
    return jsonList.map((json) => Movie.fromJson(json)).toList();
  }
}