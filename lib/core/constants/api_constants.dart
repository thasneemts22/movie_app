class ApiConstants {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrlW500 = 'https://image.tmdb.org/t/p/w500';
  static const String imageBaseUrlOriginal = 'https://image.tmdb.org/t/p/original';
  static const String imageBaseUrlW300 = 'https://image.tmdb.org/t/p/w300';

  
  static const String apiKey = String.fromEnvironment(
    'TMDB_API_KEY',
    defaultValue: '2dca580c2a14b55200e784d157207b4d', 
  );

  
  static const String trendingWeek = '/trending/all/week';
  static const String popularMovies = '/movie/popular';
  static const String nowPlayingMovies = '/movie/now_playing';
  static const String topRatedMovies = '/movie/top_rated';
  static const String upcomingMovies = '/movie/upcoming';
  static const String searchMovie = '/search/movie';
  static const String movieDetails = '/movie';
}
