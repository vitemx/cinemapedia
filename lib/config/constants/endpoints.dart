class Endpoints {
  //movies
  static String nowPlaying = '/movie/now_playing';
  static String popular = '/movie/popular';
  static String topRated = '/movie/top_rated';
  static String upcoming = '/movie/upcoming';
  static String movieById = '/movie';
  static String movieCast = '/movie/{0}/credits';
  static String searchMovie = '/search/movie';
  static String movieGenres = '/genre/movie/list';
  static String discoverMovies = '/discover/movie';

  //tv shows
  static String tvGenres = '/genre/tv/list';
  static String airingTodayTVShows = '/tv/airing_today';
  static String onTheAirTVShows = '/tv/on_the_air';
  static String popularTVShows = '/tv/popular';
  static String topRatedTVShows = '/tv/top_rated';
  static String tvById = '/tv';
  static String tvCast = '/tv/{0}/credits';
}
