import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_by_tv_show_provider.dart';
import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/providers/tvshows/tv_show_info_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TvShowScreen extends ConsumerStatefulWidget {
  static const name = 'tv-show-screen';

  final String tvShowId;

  const TvShowScreen({super.key, required this.tvShowId});

  @override
  TvShowScreenState createState() => TvShowScreenState();
}

class TvShowScreenState extends ConsumerState<TvShowScreen> {
  @override
  void initState() {
    super.initState();

    ref.read(tvShowInfoProvider.notifier).loadTvShow(widget.tvShowId);
    ref.read(actorsByTvShowProvider.notifier).loadActors(widget.tvShowId);
  }

  @override
  Widget build(BuildContext context) {
    final TvShow? tvShow = ref.watch(tvShowInfoProvider)[widget.tvShowId];

    if (tvShow == null) {
      return Scaffold(
        body: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _CustomSliverAppBar(tvShow: tvShow),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _TvDetails(tvShow: tvShow),
              childCount: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _TvDetails extends StatelessWidget {
  final TvShow tvShow;

  const _TvDetails({required this.tvShow});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  tvShow.posterPath,
                  width: size.width * 0.3,
                ),
              ),
              const SizedBox(width: 10),

              SizedBox(
                width: (size.width - 40) * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tvShow.name, style: textStyles.titleLarge),
                    Text(tvShow.overview),
                  ],
                ),
              ),
            ],
          ),
        ),

        //GENEROS PELICULA
        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(
            children: [
              ...tvShow.genreIds.map(
                (gender) => Container(
                  margin: const EdgeInsets.only(right: 10),
                  child: Chip(
                    label: Text(gender),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        _ActorsByTv(tvId: tvShow.id.toString()),
        SizedBox(height: 50),
      ],
    );
  }
}

class _ActorsByTv extends ConsumerWidget {
  final String tvId;

  const _ActorsByTv({required this.tvId});

  @override
  Widget build(BuildContext context, ref) {
    final actorsByTv = ref.watch(actorsByTvShowProvider);

    if (actorsByTv[tvId] == null) {
      return const CircularProgressIndicator(strokeWidth: 2);
    }
    final actors = actorsByTv[tvId]!;

    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: actors.length,
        itemBuilder: (context, index) {
          final actor = actors[index];

          return Container(
            padding: const EdgeInsets.all(8.0),
            width: 135,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInRight(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      actor.profilePath,
                      height: 180,
                      width: 135,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 5),

                Text(actor.name, maxLines: 2),
                Text(
                  actor.character ?? ' ',
                  maxLines: 2,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _CustomSliverAppBar extends ConsumerWidget {
  final TvShow tvShow;
  const _CustomSliverAppBar({required this.tvShow});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    final isFavorite = favoriteMovies[tvShow.id] != null;

    return SliverAppBar(
      backgroundColor: Colors.black,
      expandedHeight: size.height * 0.7,
      foregroundColor: Colors.white,
      // actions: [
      //   IconButton(
      //     onPressed: () {
      //       ref
      //           .read(favoriteMoviesProvider.notifier)
      //           .toggleFavoriteMovie(tvShow);
      //     },
      //     icon: isFavorite
      //         ? const Icon(Icons.favorite, color: Colors.red)
      //         : const Icon(Icons.favorite_border_outlined),
      //     // icon: const Icon(Icons.favorite, color: Colors.red),
      //   ),
      // ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        background: Stack(
          children: [
            SizedBox.expand(
              child: Image.network(
                tvShow.posterPath,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) return const SizedBox();
                  return FadeIn(child: child);
                },
              ),
            ),

            _CustomGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.7, 1.0],
              colors: [Colors.transparent, Colors.black],
            ),
            _CustomGradient(
              begin: Alignment.topLeft,
              stops: [0.0, 0.4],
              colors: [Colors.black87, Colors.transparent],
            ),
            _CustomGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
              stops: [0.0, 0.4],
              colors: [Colors.black87, Colors.transparent],
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomGradient extends StatelessWidget {
  final AlignmentGeometry begin;
  final AlignmentGeometry? end;
  final List<double> stops;
  final List<Color> colors;

  const _CustomGradient({
    required this.begin,
    this.end,
    required this.stops,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: begin,
            end: end ?? Alignment.centerRight,
            stops: stops,
            colors: colors,
          ),
        ),
      ),
    );
  }
}
