import 'package:cinemapedia/config/domain/entities/movie.dart';

abstract class MoviesRepository {
 Future<List<Movie>> gerNowPlaying({int page = 1});
}
