import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/tv_show.dart';

abstract class TvShowsDatasource {
  Future<List<GenreEntity>> getGenreList();

  Future<List<TvShow>> getAiringToday({int page = 1});
  Future<List<TvShow>> getOnTheAir({int page = 1});
  Future<List<TvShow>> getPopular({int page = 1});
  Future<List<TvShow>> getTopRated({int page = 1});
  Future<TvShow> getTvById(String id);
}
