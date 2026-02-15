import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:drift/drift.dart' as drift;

class DriftDatasource extends LocalStorageDatasource {
  final AppDatabase database;

  DriftDatasource([AppDatabase? databaseToUse])
    : database = databaseToUse ?? db;

  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    // construir query
    final query = database.select(database.favoriteMovies)
      ..where((table) => table.movieId.equals(movieId));
    // ejecutar query
    final favoriteMovie = await query.getSingleOrNull();
    // retornar resultado
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({
    int limit = 10,
    int offset = 0,
  }) async {
    final query = database.select(database.favoriteMovies)
      ..limit(limit, offset: offset);

    final favoriteMoviesRows = await query.get();

    final movies = favoriteMoviesRows
        .map(
          (row) => Movie(
            adult: false,
            genreIds: const [],
            originalLanguage: '',
            overview: '',
            popularity: 0,
            posterPath: row.backdropPath,
            releaseDate: DateTime.now(),
            video: false,
            voteCount: 0,
            id: row.movieId,
            originalTitle: row.originalTitle,
            backdropPath: row.backdropPath,
            title: row.title,
            voteAverage: row.voteAverage,
          ),
        )
        .toList();

    return movies;
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) async {
    final isFavorite = await isFavoriteMovie(movie.id);

    if (isFavorite) {
      final deleteQuery = database.delete(database.favoriteMovies)
        ..where((table) => table.movieId.equals(movie.id));

      await deleteQuery.go();
      return;
    }

    await database
        .into(database.favoriteMovies)
        .insert(
          FavoriteMoviesCompanion.insert(
            movieId: movie.id,
            originalTitle: movie.originalTitle,
            backdropPath: movie.backdropPath ?? '',
            title: movie.title,
            voteAverage: drift.Value(movie.voteAverage),
          ),
        );
  }
}
