import 'package:cinemapedia/domain/entities/actor.dart';

abstract class ActorsTVRepository {
  Future<List<Actor>> getActorsByTv(String tvId);
}
