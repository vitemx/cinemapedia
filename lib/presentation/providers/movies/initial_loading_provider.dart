import 'package:cinemapedia/presentation/providers/movies/genre_list_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final initialLoadingProvider = Provider<bool>((ref) {
  final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
  final popularMovies = ref.watch(popularMoviesProvider);
  final topRatedMovies = ref.watch(topRatedMoviesProvider);
  final uncomingMovies = ref.watch(uncomingMoviesProvider);
  final genres = ref.watch(genreListProvider).genres;

  // Si todos están vacíos Y los géneros también, aún está cargando
  if (nowPlayingMovies.isEmpty && 
      popularMovies.isEmpty && 
      topRatedMovies.isEmpty && 
      uncomingMovies.isEmpty && 
      genres.isEmpty) {
    return true;
  }

  return false;
});
