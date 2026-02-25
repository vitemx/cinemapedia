import 'package:cinemapedia/infrastructure/datasources/movie/actor_moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/datasources/tvShow/actor_tv_show_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/movie/actor_repository_impl.dart';
import 'package:cinemapedia/infrastructure/repositories/tvShow/actor_tv_show_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsMovieRepositoryProvider = Provider((ref) {
  return ActorRepositoryImpl(ActorMoviedbDatasource());
});

final actorsTvRepositoryProvider = Provider((ref) {
  return ActorTvShowRepositoryImpl(ActorTvShowdbDatasource());
});
