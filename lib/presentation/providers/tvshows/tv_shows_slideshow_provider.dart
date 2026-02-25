import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/presentation/providers/tvshows/tv_shows_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tvShowSlideShowProvider = Provider<List<TvShow>>((ref) {
  final popularTvShowsProvider = ref.watch(popularTvShowProvider);
  if (popularTvShowsProvider.isEmpty) return [];

  return popularTvShowsProvider.sublist(
    0,
    popularTvShowsProvider.length > 6 ? 6 : popularTvShowsProvider.length,
  );
});
