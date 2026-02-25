import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final nowPlayingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getNowPlaying;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final popularMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getPopular;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final topRatedMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getTopRated;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final uncomingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getUpcoming;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

typedef MovieCallBack = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {
  int currentPage = 0;
  bool isloading = false;
  bool hasLoaded = false;
  MovieCallBack fetchMoreMovies;
  int selectedGenreId = 0;

  MoviesNotifier({required this.fetchMoreMovies}) : super([]);

  Future<void> loadNextPage() async {
    if (isloading) return;
    if (!mounted) return;

    isloading = true;
    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);

    if (!mounted) {
      isloading = false;
      return;
    }

    // Filtrar por género si no es "Todo" (id: 0)
    final filteredMovies = selectedGenreId == 0
        ? movies
        : movies
              .where(
                (movie) => movie.genreIds.contains(selectedGenreId.toString()),
              )
              .toList();

    state = [...state, ...filteredMovies];
    await Future.delayed(const Duration(milliseconds: 300));
    isloading = false;
    hasLoaded = true;
  }

  Future<void> resetAndReload(int genreId) async {
    selectedGenreId = genreId;
    currentPage = 0;
    state = [];
    isloading = false;
    hasLoaded = false;

    // Cargar hasta encontrar al menos 10 películas o llegar a la página 5
    int attempts = 0;
    while (state.length < 10 && attempts < 5) {
      await loadNextPage();
      attempts++;
      if (selectedGenreId == 0) break;
    }

    hasLoaded = true;
  }
}
