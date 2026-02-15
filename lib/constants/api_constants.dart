import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String apiKey = dotenv.get("movie_apiKey");
  static String bearerToken = dotenv.get("movie_BearerToken");
  static String baseUrl = "https://api.themoviedb.org/3";
  static Map<String, String> get headers => {
    'Authorization': 'Bearer $bearerToken',
    'accept': 'application/json',
  };
}

class MovieConstant {
  static const String popularMovieEndpoint = "/movie/popular?language=en-US&page=";
}