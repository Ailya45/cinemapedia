import 'package:cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actors.dart';

class ActorsRepositoryImpl extends ActorsDatasource {
  final ActorsDatasource datasource;

  ActorsRepositoryImpl(this.datasource);


  @override
  Future<List<Actors>> getActorsByMovie(String movieId) {
    return datasource.getActorsByMovie(movieId);
  }
}
