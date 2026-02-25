import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final actorsByTvShowProvider =
    StateNotifierProvider<ActorsByTvMapNotifier, Map<String, List<Actor>>>((
      ref,
    ) {
      final actorsRepository = ref.watch(actorsTvRepositoryProvider);
      return ActorsByTvMapNotifier(getActors: actorsRepository.getActorsByTv);
    });

typedef GetActorsCallBack = Future<List<Actor>> Function(String tvId);

class ActorsByTvMapNotifier extends StateNotifier<Map<String, List<Actor>>> {
  final GetActorsCallBack getActors;

  ActorsByTvMapNotifier({required this.getActors}) : super({});

  Future<void> loadActors(String tvId) async {
    if (state[tvId] != null) return;

    final List<Actor> actors = await getActors(tvId);
    state = {...state, tvId: actors};
  }
}
