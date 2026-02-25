import 'package:cinemapedia/domain/datasources/movie/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movie/movies_repository.dart';

class MovieRepositoryImpl extends MoviesRepository {
  final MoviesDatasource datasource;

  MovieRepositoryImpl(this.datasource);

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    return datasource.getNowPlaying(page: page);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
    return datasource.getTopRated();
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) {
    return datasource.getUpComing();
  }

  @override
  Future<Movie> getMovieById(String id) {
    return datasource.getMovieById(id);
  }

  @override
  Future<List<Movie>> searchMovies({int page = 1, String query = ''}) {
    return datasource.searchMovies(page: page, query: query);
  }

  @override
  Future<List<GenreEntity>> getGenreList() {
    return datasource.getGenreList();
  }

  @override
  Future<List<Movie>> getMoviesByGenre({int page = 1, int genreId = 0}) {
    return datasource.getMoviesByGenre(page: page, genreId: genreId);
  }
}
