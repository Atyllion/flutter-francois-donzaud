import 'package:dio/dio.dart';
import '../models/movie.dart';

class MovieService {
  final Dio _dio = Dio();
  final Map<int, Movie> _cache = {};
  static const String _baseUrl = 'https://api.watchmode.com/v1';

  // Récupère la clé API depuis les variables d'environnement
  static const String _apiKey = String.fromEnvironment(
    'WATCHMODE_API_KEY',
    defaultValue: '', // Valeur par défaut si la clé n'est pas fournie
  );

  Future<List<MovieListItem>> getMovies({int limit = 20}) async {
    // Vérifie que la clé API est bien fournie
    if (_apiKey.isEmpty) {
      throw Exception(
        'Clé API manquante ! Lance l\'app avec --dart-define=WATCHMODE_API_KEY=ta_clé'
      );
    }

    try {
      final response = await _dio.get(
        '$_baseUrl/list-titles/',
        queryParameters: {
          'apiKey': _apiKey,
          'types': 'movie',
          'limit': limit,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> titles = response.data['titles'];
        return titles.map((json) => MovieListItem.fromJson(json)).toList();
      } else {
        throw Exception('Erreur lors du chargement des films');
      }
    } catch (e) {
      throw Exception('Erreur réseau : $e');
    }
  }

  Future<Movie> getMovieDetails(int movieId) async {
    // Retourne immédiatement le film s'il est déjà en cache
    if (_cache.containsKey(movieId)) {
      return _cache[movieId]!;
    }

    if (_apiKey.isEmpty) {
      throw Exception(
        'Clé API manquante ! Lance l\'app avec --dart-define=WATCHMODE_API_KEY=ta_clé'
      );
    }

    try {
      final response = await _dio.get(
        '$_baseUrl/title/$movieId/details/',
        queryParameters: {
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final loadedMovie = Movie.fromJson(response.data);
        _cache[movieId] = loadedMovie;
        return loadedMovie;
      } else {
        throw Exception('Erreur lors du chargement des détails');
      }
    } catch (e) {
      throw Exception('Erreur réseau : $e');
    }
  }

  /// Retourne les plateformes de streaming où le film est disponible
  Future<List<WatchSource>> getSources(int movieId) async {
    if (_apiKey.isEmpty) {
      throw Exception(
        'Clé API manquante ! Lance l\'app avec --dart-define=WATCHMODE_API_KEY=ta_clé',
      );
    }

    try {
      final response = await _dio.get(
        '$_baseUrl/title/$movieId/sources/',
        queryParameters: {
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data as List<dynamic>;
        final allSources = data
            .map((json) => WatchSource.fromJson(json as Map<String, dynamic>))
            .toList();
        
        // Filtrer pour garder uniquement les plateformes principales de type subscription
        final mainPlatforms = ['netflix', 'amazon', 'disney', 'hbo', 'hulu', 
                                'apple', 'paramount', 'peacock'];
        final filtered = allSources
            .where((s) => 
                s.sourceType.toLowerCase().contains('subscription') &&
                mainPlatforms.any((p) => s.name.toLowerCase().contains(p)))
            .take(8)
            .toList();
        
        return filtered.isNotEmpty ? filtered : allSources.take(8).toList();
      } else {
        throw Exception('Erreur lors du chargement des sources');
      }
    } catch (e) {
      throw Exception('Erreur réseau : $e');
    }
  }

  /// Retourne la liste des acteurs (casting) du film
  Future<List<CastMember>> getCast(int movieId) async {
    if (_apiKey.isEmpty) {
      throw Exception(
        'Clé API manquante ! Lance l\'app avec --dart-define=WATCHMODE_API_KEY=ta_clé',
      );
    }

    try {
      final response = await _dio.get(
        '$_baseUrl/title/$movieId/cast-crew/',
        queryParameters: {
          'apiKey': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        final List<dynamic> castList =
            (data['cast'] as List<dynamic>?) ?? [];

        return castList
            .where((json) => json != null && json is Map)
            .map((json) => CastMember.fromJson(json as Map<String, dynamic>))
            .where((member) => member.name.isNotEmpty && member.name != 'Inconnu')
            .take(15)
            .toList();
      } else {
        throw Exception('Erreur lors du chargement du casting');
      }
    } catch (e) {
      throw Exception('Erreur réseau : $e');
    }
  }
}