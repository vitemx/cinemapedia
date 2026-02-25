import 'package:cinemapedia/domain/datasources/tvShow/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/repositories/tvShow/actors_tv_repository.dart';

class ActorTvShowRepositoryImpl extends ActorsTVRepository {
  final ActorsTvDatasource datasource;
  ActorTvShowRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorsByTv(String tvId) {
    return datasource.getActorsByTv(tvId);
  }
}
