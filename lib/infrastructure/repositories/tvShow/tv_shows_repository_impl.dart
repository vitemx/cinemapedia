import 'package:cinemapedia/domain/datasources/tvShow/tv_shows_datasource.dart';
import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/domain/repositories/tvShow/tv_shows_repository.dart';

class TvShowsRepositoryImpl extends TvShowsRepository {
  final TvShowsDatasource datasource;

  TvShowsRepositoryImpl(this.datasource);

  @override
  Future<List<GenreEntity>> getGenreList() {
    return datasource.getGenreList();
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<TvShow>> getAiringToday({int page = 1}) {
    return datasource.getAiringToday(page: page);
  }

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) {
    return datasource.getOnTheAir(page: page);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);
  }

  @override
  Future<TvShow> getTvById(String id) {
    return datasource.getTvById(id);
  }
}
