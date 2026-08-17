import 'package:cinemapedia/presentation/widgets/movies/movies_horizontal_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/entities.dart';
import '../../providers/providers.dart';

final similarMoviesProvider = FutureProvider.family((ref, int movieId) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getSimilarMovies(movieId);
});

class SimilarMovies extends ConsumerWidget {
  final int movideId;

  const SimilarMovies({super.key, required this.movideId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final similarMovies = ref.watch(similarMoviesProvider(movideId));
    return similarMovies.when(
      data: (movies) => _Recomendations(movies: movies),
      error: (_, _) => const Text('Error al cargar similares'),
      loading: () => const CircularProgressIndicator(strokeWidth: 2),
    );
  }
}

class _Recomendations extends StatelessWidget {
  final List<Movie> movies;
  const _Recomendations({required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox();
    return Container(
      margin: const EdgeInsets.only(bottom: 50),
      child: MoviesHorizontalListview(movies: movies, title: 'Similares'),
    );
  }
}
