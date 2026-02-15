
import 'package:movie_mvvm_riverpod/constants/api_constants.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/services/network_service/api_service.dart';

class MovieRepository {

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

}