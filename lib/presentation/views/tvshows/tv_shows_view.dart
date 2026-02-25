import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/presentation/providers/tvshows/tv_shows_provider.dart';
import 'package:cinemapedia/presentation/providers/tvshows/tv_shows_slideshow_provider.dart';
import 'package:cinemapedia/presentation/widgets/tvshows/genres_tvshows_horizontal_listview.dart';
import 'package:cinemapedia/presentation/widgets/tvshows/tv_show_horizontal_listview.dart';
import 'package:cinemapedia/presentation/widgets/tvshows/tv_show_slideshow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:intl/intl.dart';

class TvShowsView extends ConsumerStatefulWidget {
  const TvShowsView();

  @override
  TvShowsState createState() => TvShowsState();
}

class TvShowsState extends ConsumerState<TvShowsView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(airingTodayProvider.notifier).loadNextPage();
      ref.read(onTheAirProvider.notifier).loadNextPage();
      ref.read(popularTvShowProvider.notifier).loadNextPage();
      ref.read(topRatedTvShowProvider.notifier).loadNextPage();
      ref.read(genreTvListProvider.notifier).loadGenres();
    });
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return const FullScreenLoader();

    final airigTodayTvShows = ref.watch(airingTodayProvider);
    final onTheAirTvShows = ref.watch(onTheAirProvider);
    final popularTvShows = ref.watch(popularTvShowProvider);
    final topRatedTvShows = ref.watch(topRatedTvShowProvider);
    final slideShowTvShows = ref.watch(tvShowSlideShowProvider);
    final genres = ref.watch(genreTvListProvider).genres;
    final isReloading = ref.watch(genreTvListProvider).isReloading;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              elevation: 0,
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(title: CustomAppbar()),
              automaticallyImplyLeading: false,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return Column(
                  children: [
                    GenresTvShowsHorizontalListview(genres: genres),
                    const SizedBox(height: 20),
                    if (slideShowTvShows.isNotEmpty)
                      TvShowSlideShow(tvShows: slideShowTvShows),
                    if (slideShowTvShows.isNotEmpty) SizedBox(height: 10),
                    if (popularTvShows.isNotEmpty)
                      TvShowHorizontalListView(
                        tvShows: popularTvShows,
                        title: 'Populares',
                        subTitle: DateFormat.yMMMd().format(DateTime.now()),
                        loadNextPage: () => ref
                            .read(popularTvShowProvider.notifier)
                            .loadNextPage(),
                      ),

                    if (airigTodayTvShows.isNotEmpty)
                      TvShowHorizontalListView(
                        tvShows: airigTodayTvShows,
                        title: 'Al aire hoy',
                        subTitle: 'Ver Más',
                        loadNextPage: () => ref
                            .read(airingTodayProvider.notifier)
                            .loadNextPage(),
                      ),

                    if (onTheAirTvShows.isNotEmpty)
                      TvShowHorizontalListView(
                        tvShows: onTheAirTvShows,
                        title: 'En el aire',
                        subTitle: 'Ver Más',
                        loadNextPage: () =>
                            ref.read(onTheAirProvider.notifier).loadNextPage(),
                      ),

                    if (topRatedTvShows.isNotEmpty)
                      TvShowHorizontalListView(
                        tvShows: topRatedTvShows,
                        title: 'Mejor calificadas',
                        subTitle: 'Ver Más',
                        loadNextPage: () => ref
                            .read(topRatedTvShowProvider.notifier)
                            .loadNextPage(),
                      ),

                    SizedBox(height: 90),
                  ],
                );
              }, childCount: 1),
            ),
          ],
        ),
        if (isReloading)
          Container(
            color: Colors.black54,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
      ],
    );
  }
}
