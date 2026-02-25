import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TvShowHorizontalListView extends StatefulWidget {
  final List<TvShow> tvShows;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;

  const TvShowHorizontalListView({
    super.key,
    required this.tvShows,
    this.title,
    this.subTitle,
    this.loadNextPage,
  });

  @override
  State<TvShowHorizontalListView> createState() =>
      _TvShowHorizontalListviewState();
}

class _TvShowHorizontalListviewState extends State<TvShowHorizontalListView> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;

      if ((scrollController.position.pixels + 200) >=
          scrollController.position.maxScrollExtent) {
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: Column(
        children: [
          if (widget.title != null || widget.subTitle != null)
            _Title(title: widget.title, subTitle: widget.subTitle),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.tvShows.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return FadeInRight(
                  child: _Slide(tvShow: widget.tvShows[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final TvShow tvShow;

  const _Slide({required this.tvShow});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //* Imagen + Badge
          SizedBox(
            width: 150,
            height: 220,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: GestureDetector(
                    onTap: () => context.push('/home/0/tv/${tvShow.id}'),
                    child: Image.network(
                      tvShow.posterPath,
                      fit: BoxFit.cover,
                      width: 150,
                      height: 220,
                    ),
                  ),
                ),

                //* Badge Rating
                Positioned(
                  top: -5,
                  left: -8,
                  height: 30,
                  width: 45,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      tvShow.voteAverage.toStringAsFixed(1),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          //* Title
          SizedBox(
            width: 150,
            height: 40,
            child: Text(
              tvShow.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textStyles.titleSmall,
            ),
          ),

          // //* Popularidad (dejamos solo esto abajo)
          // SizedBox(
          //   width: 150,
          //   child: Text(
          //     HumanFormats.number(movie.popularity),
          //     style: textStyles.bodySmall,
          //   ),
          // ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final String? title;
  final String? subTitle;

  const _Title({this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (title != null) Text(title!, style: titleStyle),
          const Spacer(),

          if (subTitle != null)
            FilledButton.tonal(
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              onPressed: () {},
              child: Text(subTitle!),
            ),
        ],
      ),
    );
  }
}
