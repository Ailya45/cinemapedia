import 'package:cinemapedia/domain/entities/actors.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final actorsByMovieProvider =
    StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actors>>>((ref) {
      final actorsRepository = ref.watch(actorsRepositoryProvider);

      return ActorsByMovieNotifier(getActors: actorsRepository.getActorsByMovie);
    });

typedef GetActorsMovieCallback = Future<List<Actors>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<Actors>>> {
  final GetActorsMovieCallback getActors;
  ActorsByMovieNotifier({required this.getActors}) : super({});

  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;

    final List<Actors> actors = await getActors(movieId);
    state = {...state, movieId: actors};
  }
}
