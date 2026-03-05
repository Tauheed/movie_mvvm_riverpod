
import 'package:movie_mvvm_riverpod/constants/api_constants.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_genre.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/services/network_service/api_service.dart';

class MovieRepository {

  static final MovieRepository _singleton = MovieRepository._internal();

  factory MovieRepository() {
    return _singleton;
  }

  MovieRepository._internal();

  List<MoviesGenre> genreList = [];

  Future<List<MoviesModel>?> getMovieResponse({required int pageIndex}) async {
    List<MoviesModel>? movieList;

    try {
      dynamic result = await APIService().getRequest(
          MovieConstant.popularMovieEndpoint + pageIndex.toString());
      if (result != null) {
        movieList = (result["results"] as List)
            .map((element) => MoviesModel.fromJson(element))
            .toList();
      }
    } catch (e) {
      rethrow;
    }

    return movieList;
  }

  Future<List<MoviesGenre>> getMovieGenreResponse() async {
    //List<MoviesGenre> genreList = [];

    try {
      dynamic result = await APIService().getRequest(
          MovieConstant.movieGenereEndpoint);
      if (result != null) {
        genreList = (result["genres"] as List)
            .map((element) => MoviesGenre.fromJson(element))
            .toList();
      }
    } catch (e) {
      rethrow;
    }

    return genreList;
  }

}