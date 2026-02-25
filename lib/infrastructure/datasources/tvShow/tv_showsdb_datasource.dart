import 'package:cinemapedia/config/constants/endpoints.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/tvShow/tv_shows_datasource.dart';
import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/infrastructure/mappers/genre_mapper.dart';
import 'package:cinemapedia/infrastructure/mappers/tv_show_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/genre_response.dart';
import 'package:cinemapedia/infrastructure/models/tvshowsdb/tv_show_details.dart';
import 'package:cinemapedia/infrastructure/models/tvshowsdb/tv_shows_response.dart';
import 'package:dio/dio.dart';

class TvShowsdbDatasource extends TvShowsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.BaseUrl,
      queryParameters: {
        'api_key': Environment.TheMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<TvShow> _josnToTvShows(Map<String, dynamic> json) {
    final tvDBResponse = TvShowResponse.fromJson(json);

    final List<TvShow> movies = tvDBResponse.results
        .where((tvShowDb) => tvShowDb.posterPath != 'no-poster')
        .map((tvShowDb) => TvShowMapper.tvShowToEntity(tvShowDb))
        .toList();

    return movies;
  }

  @override
  Future<List<GenreEntity>> getGenreList() async {
    final response = await dio.get(
      Endpoints.tvGenres,
      queryParameters: {'language': 'es-MX'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load genres');
    }

    final genreResponse = GenreResponse.fromJson(response.data);

    final List<GenreEntity> genres = genreResponse.genres
        .map((genreDb) => GenreMapper.genreToEntity(genreDb))
        .toList();

    genres.insert(0, GenreEntity(id: 0, name: 'Todo'));

    return genres;
  }

  @override
  Future<List<TvShow>> getPopular({int page = 1}) async {
    final response = await dio.get(
      Endpoints.popularTVShows,
      queryParameters: {'language': 'es-MX', 'page': page},
    );
    return _josnToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getAiringToday({int page = 1}) async {
    final response = await dio.get(
      Endpoints.airingTodayTVShows,
      queryParameters: {'language': 'es-MX', 'page': page},
    );
    return _josnToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getOnTheAir({int page = 1}) async {
    final response = await dio.get(
      Endpoints.onTheAirTVShows,
      queryParameters: {'language': 'es-MX', 'page': page},
    );
    return _josnToTvShows(response.data);
  }

  @override
  Future<List<TvShow>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      Endpoints.topRatedTVShows,
      queryParameters: {'language': 'es-MX', 'page': page},
    );
    return _josnToTvShows(response.data);
  }

  @override
  Future<TvShow> getTvById(String id) async {
    final response = await dio.get('${Endpoints.tvById}/$id');

    if (response.statusCode != 200)
      throw Exception('Movie with id $id not found');

    final tvDetails = TvShowDetail.fromJson(response.data);
    final TvShow movie = TvShowMapper.tvShowDetailsToEntity(tvDetails);
    return movie;
  }
}
