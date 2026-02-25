import 'package:cinemapedia/domain/entities/actor.dart';

abstract class ActorsTvDatasource {
  Future<List<Actor>> getActorsByTv(String tvId);
}
