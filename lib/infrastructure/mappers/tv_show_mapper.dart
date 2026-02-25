import 'package:cinemapedia/domain/entities/tv_show.dart';
import 'package:cinemapedia/infrastructure/models/tvshowsdb/tv_show_details.dart';
import 'package:cinemapedia/infrastructure/models/tvshowsdb/tv_shows_db.dart';

class TvShowMapper {
  static TvShow tvShowToEntity(TvShowsDb tvShow) => TvShow(
    adult: tvShow.adult,
    backdropPath:
        (tvShow.backdropPath != null && tvShow.backdropPath!.isNotEmpty)
        ? 'https://image.tmdb.org/t/p/w500${tvShow.backdropPath}'
        : 'https://easimages.basnop.com/default-image_600.png',
    genreIds: tvShow.genreIds.map((e) => e.toString()).toList(),
    id: tvShow.id,
    originalLanguage: tvShow.originalLanguage ?? '',
    originalName: tvShow.originalName,
    overview: tvShow.overview,
    popularity: tvShow.popularity,
    posterPath: tvShow.posterPath.isNotEmpty
        ? 'https://image.tmdb.org/t/p/w500${tvShow.posterPath}'
        : 'https://easimages.basnop.com/default-image_600.png',
    firstAirDate: tvShow.firstAirDate != null
        ? DateTime.parse(tvShow.firstAirDate!)
        : DateTime.now(),
    name: tvShow.name,
    voteAverage: tvShow.voteAverage,
    voteCount: tvShow.voteCount,
  );

  static TvShow tvShowDetailsToEntity(TvShowDetail movieDetails) => TvShow(
    adult: movieDetails.adult,
    backdropPath: movieDetails.backdropPath != ''
        ? 'https://image.tmdb.org/t/p/w500${movieDetails.backdropPath}'
        : 'https://easimages.basnop.com/default-image_600.png',
    genreIds: movieDetails.genres.map((e) => e.name).toList(),
    id: movieDetails.id,
    originalLanguage: movieDetails.originalLanguage,
    originalName: movieDetails.originalName,
    overview: movieDetails.overview,
    popularity: movieDetails.popularity,
    posterPath: movieDetails.posterPath != ''
        ? 'https://image.tmdb.org/t/p/w500${movieDetails.posterPath}'
        : 'no-poster',
    firstAirDate: movieDetails.firstAirDate,
    name: movieDetails.name,
    voteAverage: movieDetails.voteAverage,
    voteCount: movieDetails.voteCount,
  );
}
