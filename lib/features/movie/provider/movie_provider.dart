import 'package:flutter/cupertino.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/repository/movie_repository.dart';

class MovieProvider extends ChangeNotifier{

  // static final MovieProvider _singleton = MovieProvider._internal();
  //
  // factory MovieProvider() {
  //   return _singleton;
  // }
  //
  // MovieProvider._internal();

  List<MoviesModel>? movieList;

  void getMovieList() async{
    //movieList = await MovieRepository().getMovieResponse();
    notifyListeners();
  }
}