import 'dart:convert';

GenreResponse genreResponseFromJson(String str) =>
    GenreResponse.fromJson(json.decode(str));

class GenreResponse {
  final List<Genre> genres;

  GenreResponse({required this.genres});

  factory GenreResponse.fromJson(Map<String, dynamic> json) => GenreResponse(
    genres: List<Genre>.from(json["genres"].map((x) => Genre.fromJson(x))),
  );
}

class Genre {
  final int id;
  final String name;

  Genre({required this.id, required this.name});

  factory Genre.fromJson(Map<String, dynamic> json) =>
      Genre(id: json["id"], name: json["name"]);
}
