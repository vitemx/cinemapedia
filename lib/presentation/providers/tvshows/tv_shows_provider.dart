import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/presentation/providers/tvshows/tv_shows_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final airingTodayProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
      final fetchMoreTvShows = ref
          .watch(tvShowsRepositoryProvider)
          .getAiringToday;

      return TvShowsNotifier(fetchMoreTvShows: fetchMoreTvShows);
    });

final onTheAirProvider = StateNotifierProvider<TvShowsNotifier, List<TvShow>>((
  ref,
) {
  final fetchMoreMovies = ref.watch(tvShowsRepositoryProvider).getOnTheAir;

  return TvShowsNotifier(fetchMoreTvShows: fetchMoreMovies);
});

final popularTvShowProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
      final fetchMoreTvShows = ref.watch(tvShowsRepositoryProvider).getPopular;

      return TvShowsNotifier(fetchMoreTvShows: fetchMoreTvShows);
    });

final topRatedTvShowProvider =
    StateNotifierProvider<TvShowsNotifier, List<TvShow>>((ref) {
      final fetchMoreTvShows = ref.watch(tvShowsRepositoryProvider).getTopRated;

      return TvShowsNotifier(fetchMoreTvShows: fetchMoreTvShows);
    });

typedef TvShowCallBack = Future<List<TvShow>> Function({int page});

class TvShowsNotifier extends StateNotifier<List<TvShow>> {
  int currentPage = 0;
  bool isloading = false;
  bool hasLoaded = false;
  TvShowCallBack fetchMoreTvShows;
  int selectedGenreId = 0;

  TvShowsNotifier({required this.fetchMoreTvShows}) : super([]);

  Future<void> loadNextPage() async {
    if (isloading) return;
    if (!mounted) return;

    isloading = true;
    currentPage++;
    final List<TvShow> movies = await fetchMoreTvShows(page: currentPage);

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
