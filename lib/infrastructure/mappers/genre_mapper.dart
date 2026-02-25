import 'package:cinemapedia/domain/entities/genre.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/genre_response.dart';

class GenreMapper {
  static GenreEntity genreToEntity(Genre genre) =>
      GenreEntity(id: genre.id, name: genre.name);
}
