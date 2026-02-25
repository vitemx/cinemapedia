import 'package:cinemapedia/config/constants/endpoints.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movie/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/mappers/genre_mapper.dart';
import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/genre_response.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:dio/dio.dart';

class MoviedbDatasource extends MoviesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.BaseUrl,
      queryParameters: {
        'api_key': Environment.TheMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<Movie> _jsonToMovies(Map<String, dynamic> json) {
    final movieDBResponse = MoviedbResponse.fromJson(json);

    final List<Movie> movies = movieDBResponse.results
        .where((movieDb) => movieDb.posterPath != 'no-poster')
        .map((movieDb) => MovieMapper.movieDBToEntity(movieDb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      Endpoints.nowPlaying,
      queryParameters: {'page': page},
    );

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get(
      Endpoints.popular,
      queryParameters: {'page': page},
    );

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get(
      Endpoints.topRated,
      queryParameters: {'page': page},
    );

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getUpComing({int page = 1}) async {
    final response = await dio.get(
      Endpoints.upcoming,
      queryParameters: {'page': page},
    );

    return _jsonToMovies(response.data);
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get('${Endpoints.movieById}/$id');

    if (response.statusCode != 200)
      throw Exception('Movie with id $id not found');

    final movieDetails = MovieDetails.fromJson(response.data);
    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);
    return movie;
  }

  @override
  Future<List<Movie>> searchMovies({int page = 1, String query = ''}) async {
    if (query.isEmpty) return [];

    final response = await dio.get(
      Endpoints.searchMovie,
      queryParameters: {'page': page, 'query': query},
    );

    return _jsonToMovies(response.data);
  }

  @override
  Future<List<GenreEntity>> getGenreList() async {
    final response = await dio.get(
      Endpoints.movieGenres,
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
  Future<List<Movie>> getMoviesByGenre({int page = 1, int genreId = 0}) async {
    final response = await dio.get(
      Endpoints.discoverMovies,
      queryParameters: {'page': page, if (genreId != 0) 'with_genres': genreId},
    );

    return _jsonToMovies(response.data);
  }
}
