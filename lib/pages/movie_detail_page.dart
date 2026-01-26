import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

class MovieDetailPage extends StatefulWidget {
  final MovieService movieService;
  final int movieId;

  const MovieDetailPage({
    super.key,
    required this.movieService,
    required this.movieId,
  });

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  Movie? movie;
  bool isLoading = true;
  String? errorMessage;
  List<WatchSource> sources = [];
  List<CastMember> cast = [];
  YoutubePlayerController? _youtubeController;

  @override
  void initState() {
    super.initState();
    _loadMovieDetails();
  }

  @override
  void dispose() {
    _youtubeController?.dispose();
    super.dispose();
  }

  void _initializeYoutubePlayer(String? trailerUrl) {
    if (trailerUrl == null || trailerUrl.isEmpty) return;

    final videoId = YoutubePlayer.convertUrlToId(trailerUrl);
    if (videoId != null) {
      _youtubeController = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
      );
    }
  }

  Future<void> _loadMovieDetails() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final loadedMovie = await widget.movieService.getMovieDetails(
        widget.movieId,
      );

      // On charge en plus les sources et le casting, mais si ça échoue
      // on n’empêche pas l’affichage de la page de détails.
      List<WatchSource> loadedSources = [];
      List<CastMember> loadedCast = [];
      try {
        loadedSources = await widget.movieService.getSources(widget.movieId);
      } catch (_) {}
      try {
        loadedCast = await widget.movieService.getCast(widget.movieId);
      } catch (_) {}

      setState(() {
        movie = loadedMovie;
        sources = loadedSources;
        cast = loadedCast;
        isLoading = false;
      });

      // Initialiser le lecteur YouTube après le setState
      _initializeYoutubePlayer(loadedMovie.trailer);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie?.title ?? 'Chargement...')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(errorMessage!, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loadMovieDetails,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image du poster
                  Image.network(
                    movie!.posterUrl,
                    width: double.infinity,
                    height: 500,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 500,
                      color: Colors.grey[300],
                      child: const Icon(Icons.movie, size: 100),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Note et année
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 28,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              movie!.userRating.toStringAsFixed(1),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '/ 10',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue[700],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${movie!.year}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        // Genres
                        if (movie!.genreNames.isNotEmpty) ...[
                          Wrap(
                            spacing: 8,
                            children: movie!.genreNames
                                .map(
                                  (genre) => Chip(
                                    label: Text(genre),
                                    backgroundColor: Colors.blue[100],
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 20),
                        ],
                        // Synopsis
                        const Text(
                          'Synopsis',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          movie!.plotOverview,
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                        // Bande-annonce YouTube si disponible
                        if (_youtubeController != null) ...[
                          const SizedBox(height: 24),
                          const Text(
                            'Bande-annonce',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: YoutubePlayer(
                              controller: _youtubeController!,
                              showVideoProgressIndicator: true,
                              progressIndicatorColor: Colors.red,
                              progressColors: const ProgressBarColors(
                                playedColor: Colors.red,
                                handleColor: Colors.redAccent,
                              ),
                            ),
                          ),
                        ],
                        if (sources.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          const Text(
                            'Où regarder ?',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: sources
                                .map(
                                  (s) => Chip(
                                    avatar: const Icon(Icons.tv, size: 18),
                                    label: Text(s.name),
                                    backgroundColor: Colors.green[100],
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                        if (cast.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          const Text(
                            'Casting principal',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: cast
                                .take(10)
                                .map(
                                  (c) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 2,
                                    ),
                                    child: Text(
                                      c.character != null &&
                                              c.character!.isNotEmpty
                                          ? '• ${c.name} (${c.character})'
                                          : '• ${c.name}',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
