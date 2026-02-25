import 'package:cinemapedia/presentation/providers/movies/genre_list_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/genres_horizontal_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cinemapedia/presentation/providers/providers.dart'
    hide genreTvListProvider;
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:intl/intl.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView();

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends ConsumerState<HomeView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
      ref.read(popularMoviesProvider.notifier).loadNextPage();
      ref.read(topRatedMoviesProvider.notifier).loadNextPage();
      ref.read(uncomingMoviesProvider.notifier).loadNextPage();
      ref.read(genreListProvider.notifier).loadGenres();
    });
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return const FullScreenLoader();

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final slideShowMovies = ref.watch(moviesSlideShowProvider);
    final popularMovies = ref.watch(popularMoviesProvider);
    final topRatedMovies = ref.watch(topRatedMoviesProvider);
    final uncomingMovies = ref.watch(uncomingMoviesProvider);
    final genres = ref.watch(genreListProvider).genres;
    final isReloading = ref.watch(genreListProvider).isReloading;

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
                    // CustomAppbar(),
                    GenresHorizontalListview(genres: genres),
                    const SizedBox(height: 20),
                    if (slideShowMovies.isNotEmpty)
                      MoviesSlideshow(movies: slideShowMovies),
                    if (slideShowMovies.isNotEmpty) SizedBox(height: 10),
                    if (nowPlayingMovies.isNotEmpty)
                      MovieHorizontalListview(
                        movies: nowPlayingMovies,
                        title: 'En cines',
                        subTitle: DateFormat.yMMMd().format(DateTime.now()),
                        loadNextPage: () => ref
                            .read(nowPlayingMoviesProvider.notifier)
                            .loadNextPage(),
                      ),

                    if (popularMovies.isNotEmpty)
                      MovieHorizontalListview(
                        movies: popularMovies,
                        title: 'Populares',
                        subTitle: 'Ver Más',
                        loadNextPage: () => ref
                            .read(popularMoviesProvider.notifier)
                            .loadNextPage(),
                      ),

                    if (uncomingMovies.isNotEmpty)
                      MovieHorizontalListview(
                        movies: uncomingMovies,
                        title: 'Próximamente',
                        subTitle: 'Ver Más',
                        loadNextPage: () => ref
                            .read(uncomingMoviesProvider.notifier)
                            .loadNextPage(),
                      ),

                    if (topRatedMovies.isNotEmpty)
                      MovieHorizontalListview(
                        movies: topRatedMovies,
                        title: 'Mejor calificadas',
                        subTitle: 'Ver Más',
                        loadNextPage: () => ref
                            .read(topRatedMoviesProvider.notifier)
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
