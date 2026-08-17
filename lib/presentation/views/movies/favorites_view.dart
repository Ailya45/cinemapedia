import 'package:cinemapedia/presentation/providers/storage/favorites_movies_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/movie_masonry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> with AutomaticKeepAliveClientMixin {
  @override
  void initState() {
    ref.read(favoriteMoviesProvider.notifier).loadNextPage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    final movieList = favoriteMovies.values.toList();
    final colorPrimary = Theme.of(context).colorScheme.primary;

    if (movieList.isEmpty) {
      return Scaffold(
        body:  Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 100, color: colorPrimary),
            Text('Ohh no!!', style: TextStyle(color: colorPrimary, fontSize: 30)),
            const Text('No hay peliculas favoritas', style: TextStyle(color: Colors.grey)),

            FilledButton(onPressed: () => context.go('/home/0'), child: const Text('Empezar a buscar')),
          ],
        )),
      );
    }

    return Scaffold(
      body: MovieMasonry(
        movies: movieList,
        loadNextPage: () =>
            ref.read(favoriteMoviesProvider.notifier).loadNextPage(),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
