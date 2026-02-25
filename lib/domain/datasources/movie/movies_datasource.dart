import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesDatasource {
  Future<List<Movie>> getNowPlaying({int page = 1});

  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<List<Movie>> getUpComing({int page = 1});

  Future<Movie> getMovieById(String id);

  Future<List<Movie>> searchMovies({int page = 1, String query});

  Future<List<GenreEntity>> getGenreList();

  Future<List<Movie>> getMoviesByGenre({int page = 1, int genreId});
}
