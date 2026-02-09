import 'package:cinemapedia/config/constants/endpoints.dart';
import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/infrastructure/mappers/actor_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/credits_response.dart';
import 'package:dio/dio.dart';

class ActorMoviedbDatasource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.BaseUrl,
      queryParameters: {
        'api_key': Environment.TheMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  List<Actor> _jsonToActors(Map<String, dynamic> json) {
    final creditsResponse = CreditsResponse.fromJson(json);
    final List<Actor> cast = creditsResponse.cast
        .map((cast) => ActorMapper.castToEntity(cast))
        .toList();
    return cast;
  }

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async {
    final response = await dio.get(
      Endpoints.GET_CAST_BY_MOVIE.replaceFirst('{0}', movieId),
    );

    return _jsonToActors(response.data);
  }
}
