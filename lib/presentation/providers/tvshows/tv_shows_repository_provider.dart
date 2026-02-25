import 'package:cinemapedia/infrastructure/datasources/tvShow/tv_showsdb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/tvShow/tv_shows_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowsRepositoryProvider = Provider((ref) {
  return TvShowsRepositoryImpl(TvShowsdbDatasource());
});
