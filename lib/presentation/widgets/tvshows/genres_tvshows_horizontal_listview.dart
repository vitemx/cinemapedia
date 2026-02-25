import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/presentation/providers/tvshows/genre_tv_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenresTvShowsHorizontalListview extends ConsumerStatefulWidget {
  final List<GenreEntity> genres;

  const GenresTvShowsHorizontalListview({super.key, required this.genres});

  @override
  ConsumerState<GenresTvShowsHorizontalListview> createState() =>
      _GenresHorizontalListviewState();
}

class _GenresHorizontalListviewState
    extends ConsumerState<GenresTvShowsHorizontalListview> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.genres.isNotEmpty &&
          ref.read(genreTvListProvider).selectedGenre == null) {
        ref.read(genreTvListProvider.notifier).selectGenre(widget.genres.first);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedGenre = ref.watch(genreTvListProvider).selectedGenre;

    return SizedBox(
      height: 50,
      child: ListView.builder(
        key: const PageStorageKey('genres_listview'),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: widget.genres.length,
        itemBuilder: (context, index) {
          final genre = widget.genres[index];
          final isSelected = selectedGenre?.id == genre.id;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(genre.name),
              showCheckmark: false,
              selected: isSelected,
              onSelected: (_) async {
                final genreNotifier = ref.read(genreTvListProvider.notifier);
                genreNotifier.selectGenre(genre);
                genreNotifier.setReloading(true);

                await Future.wait([
                  // ref
                  //     .read(nowPlayingMoviesProvider.notifier)
                  //     .resetAndReload(genre.id),
                  // ref
                  //     .read(popularMoviesProvider.notifier)
                  //     .resetAndReload(genre.id),
                  // ref
                  //     .read(topRatedMoviesProvider.notifier)
                  //     .resetAndReload(genre.id),
                  // ref
                  //     .read(uncomingMoviesProvider.notifier)
                  //     .resetAndReload(genre.id),
                ]);

                genreNotifier.setReloading(false);
              },
            ),
          );
        },
      ),
    );
  }
}
