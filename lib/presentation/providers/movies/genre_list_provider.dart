import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/domain/repositories/movie/movies_repository.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final genreListProvider = StateNotifierProvider<GenreNotifier, GenreState>((
  ref,
) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return GenreNotifier(movieRepository: movieRepository);
});

class GenreState {
  final List<GenreEntity> genres;
  final GenreEntity? selectedGenre;
  final bool isLoading;
  final bool isReloading;

  GenreState({
    this.genres = const [],
    this.selectedGenre,
    this.isLoading = false,
    this.isReloading = false,
  });

  GenreState copyWith({
    List<GenreEntity>? genres,
    GenreEntity? selectedGenre,
    bool? isLoading,
    bool? isReloading,
  }) {
    return GenreState(
      genres: genres ?? this.genres,
      selectedGenre: selectedGenre,
      isLoading: isLoading ?? this.isLoading,
      isReloading: isReloading ?? this.isReloading,
    );
  }
}

class GenreNotifier extends StateNotifier<GenreState> {
  final MoviesRepository movieRepository;

  GenreNotifier({required this.movieRepository}) : super(GenreState());

  Future<void> loadGenres() async {
    if (state.genres.isNotEmpty) return;

    state = GenreState(
      isLoading: true,
      genres: state.genres,
      selectedGenre: state.selectedGenre,
    );
    final genres = await movieRepository.getGenreList();
    state = GenreState(
      genres: genres,
      isLoading: false,
      selectedGenre: state.selectedGenre,
    );
  }

  void selectGenre(GenreEntity genre) {
    state = GenreState(
      genres: state.genres,
      selectedGenre: genre,
      isLoading: state.isLoading,
      isReloading: state.isReloading,
    );
  }

  void setReloading(bool value) {
    state = GenreState(
      genres: state.genres,
      selectedGenre: state.selectedGenre,
      isLoading: state.isLoading,
      isReloading: value,
    );
  }

  void clearSelection() {
    state = GenreState(
      genres: state.genres,
      selectedGenre: null,
      isLoading: state.isLoading,
      isReloading: state.isReloading,
    );
  }
}
