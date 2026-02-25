import 'package:cinemapedia/infrastructure/models/tvshowsdb/tv_shows_db.dart';

class TvShowResponse {
  final int page;
  final List<TvShowsDb> results;
  final int totalPages;
  final int totalResults;

  TvShowResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TvShowResponse.fromJson(Map<String, dynamic> json) => TvShowResponse(
    page: json["page"],
    results: List<TvShowsDb>.from(
      json["results"].map((x) => TvShowsDb.fromJson(x)),
    ),
    totalPages: json["total_pages"],
    totalResults: json["total_results"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "results": List<dynamic>.from(results.map((x) => x.toJson())),
    "total_pages": totalPages,
    "total_results": totalResults,
  };
}
