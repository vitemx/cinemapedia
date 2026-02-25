import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/legacy.dart';

final tvShowInfoProvider =
    StateNotifierProvider<TvShowMapNotifier, Map<String, TvShow>>((ref) {
      final tvShowRepository = ref.watch(tvShowsRepositoryProvider);
      return TvShowMapNotifier(getTvShow: tvShowRepository.getTvById);
    });

typedef GetTvCallBack = Future<TvShow> Function(String tvId);

class TvShowMapNotifier extends StateNotifier<Map<String, TvShow>> {
  final GetTvCallBack getTvShow;

  TvShowMapNotifier({required this.getTvShow}) : super({});

  Future<void> loadTvShow(String tvId) async {
    if (state[tvId] != null) return;
    final tvShow = await getTvShow(tvId);

    state = {...state, tvId: tvShow};
  }
}
