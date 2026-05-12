import 'package:cinemapedia/config/domain/entities/movie.dart';

abstract class MoviesDatasources {
 Future<List<Movie>> gerNowPlaying({int page = 1});
}
