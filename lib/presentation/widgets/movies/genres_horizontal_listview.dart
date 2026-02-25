import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/presentation/providers/movies/genre_list_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GenresHorizontalListview extends ConsumerStatefulWidget {
  final List<GenreEntity> genres;

  const GenresHorizontalListview({super.key, required this.genres});

  @override
  ConsumerState<GenresHorizontalListview> createState() =>
      _GenresHorizontalListviewState();
}

class _GenresHorizontalListviewState
    extends ConsumerState<GenresHorizontalListview> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.genres.isNotEmpty &&
          ref.read(genreListProvider).selectedGenre == null) {
        ref.read(genreListProvider.notifier).selectGenre(widget.genres.first);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedGenre = ref.watch(genreListProvider).selectedGenre;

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
                final genreNotifier = ref.read(genreListProvider.notifier);
                genreNotifier.selectGenre(genre);
                genreNotifier.setReloading(true);

                await Future.wait([
                  ref
                      .read(nowPlayingMoviesProvider.notifier)
                      .resetAndReload(genre.id),
                  ref
                      .read(popularMoviesProvider.notifier)
                      .resetAndReload(genre.id),
                  ref
                      .read(topRatedMoviesProvider.notifier)
                      .resetAndReload(genre.id),
                  ref
                      .read(uncomingMoviesProvider.notifier)
                      .resetAndReload(genre.id),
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
