import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

class DriftDatasource extends LocalStorageDatasource {
  final AppDatabase database;

  DriftDatasource([AppDatabase? database]) : database = database ?? db;

  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    //Construir query
    final query = database.select(database.favoriteMovies)
      ..where((table) => table.movieId.equals(movieId));
    //Ejecutar query
    final favoriteMovie = await query.getSingleOrNull();

    //Retornar bool
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({
    int limite = 10,
    int offset = 0,
  }) async {
    //Construir query

    final query = database.select(database.favoriteMovies)
      ..limit(limite, offset: offset);

    //Ejecutar query
    final favoriteMoviesRows = await query.get();

    final movies = favoriteMoviesRows
        .map(
          (row) => Movie(
            adult: false,
            backdropPath: row.backdropPath,
            genreIds: const [],
            id: row.movieId,
            originalLanguage: '',
            originalTitle: row.originalTitle,
            overview: '',
            popularity: 0,
            posterPath: row.posterPath,
            releaseDate: DateTime.now(),
            title: row.title,
            video: false,
            voteAverage: row.voteAverage,
            voteCount: 0,
          ),
        )
        .toList();

    //Retornar bool
    return movies;
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) async {
    //query
    final isFavorite = await isFavoriteMovie(movie.id);

    //Ejecutar query
    if (isFavorite) {
      final deleteQuery = database.delete(database.favoriteMovies)
        ..where((table) => table.movieId.equals(movie.id));
      await deleteQuery.go();
      return;
    }

    await database
        .into(database.favoriteMovies)
        .insert(
          FavoriteMoviesCompanion.insert(
            movieId: movie.id,
            backdropPath: movie.backdropPath,
            originalTitle: movie.originalTitle,
            posterPath: movie.posterPath,
            title: movie.title,
          ),
        );
  }
}
