import 'package:cinemapedia/infrastructure/datasources/moviedb_datasources.dart';
import 'package:cinemapedia/infrastructure/repositories/moviedb_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieRepositoryProvider = Provider((ref) {
  return MoviedbRepositoryImpl(MoviedbDatasources());
});
 