import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_genre.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_state.dart';
import 'package:movie_mvvm_riverpod/features/movie/repository/movie_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final moviesProvider = StateNotifierProvider<MovieProvider, MovieState>(
  (_) => MovieProvider(),
);

class MovieProvider extends StateNotifier<MovieState> {
  MovieProvider() : super(MovieState());

  final String favKey = "FavoriteKey";
  //List<MoviesModel> favList = [];

  Future<void> fetchMovies() async {
    if (state.isLoading) {
      return;
    }

    state = state.copyWith(isLoading: true);

    try {
      if (state.movieGenreList.isEmpty) {
        List<MoviesGenre> genreList = await MovieRepository()
            .getMovieGenreResponse();
        state = state.copyWith(movieGenreList: genreList);
      }

      List<MoviesModel> movieListArry =
          await MovieRepository().getMovieResponse(
            pageIndex: state.currentPageIndex,
          ) ??
          [];

      // Dont add or increase currentPageIndex if response movie is empty.
      if (movieListArry.isNotEmpty) {
        state = (state.copyWith(
          movieList: [...state.movieList, ...movieListArry],
          currentPageIndex: state.currentPageIndex + 1,
          isLoading: false,
        ));
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(isFetchError: e.toString(), isLoading: false);
      rethrow;
    }
  }

  void selectedMovie(MoviesModel movObj) {
    state = state.copyWith(selectedMovie: movObj);
  }

  void favoriteSelectUnselect(MoviesModel movObj) async {
    //MoviesModel obj = state.movieList[index];
    //movObj.isFavorite = !movObj.isFavorite;

    MoviesModel foundMovie = state.movieList.firstWhere(
      (product) => product.id == movObj.id,
    );
    foundMovie.isFavorite = !foundMovie.isFavorite;
    //print(state.movieList);

    // List<MoviesModel> newList = state.movieList.map((object) {
    //   if (object.id == movObj.id) {
    //     return movObj; // Return the new, updated object
    //   }
    //   return object; // Otherwise, return the original object
    // }).toList(); // Convert the resulting Iterable back to a List

    // state = state.copyWith (
    //   movieList: newList
    // );

    state = state.copyWith(movieList: state.movieList);

    await saveFavoriteInDB();
  }

  /*void favoriteClearAll() async {
    state.movieList.map((movie) {
      movie.isFavorite = false;
    }).toList();
  }*/

  void clearAllFavorite() {
    //items.forEach((item) => item.isSelected = false);
    List<MoviesModel> movObj = state.movieList
        .where((item) => item.isFavorite == true)
        .toList();

    movObj.forEach((item) => item.isFavorite = false);

    state = state.copyWith(movieList: state.movieList);
  }

  //List<MoviesModel> getFavoriteList() {
  void getFavoriteList() {
    // List<MoviesModel> favList = state.movieList
    //     .where((item) => item.isFavorite == true)
    //     .toList();
    state = state.copyWith(
      favMovieList: state.movieList
          .where((item) => item.isFavorite == true)
          .toList(),
    );

    //return favList;
  }

  Future saveFavoriteInDB() async {
    List<MoviesModel> favMovList = state.movieList
        .where((item) => item.isFavorite == true)
        .toList();

    String jsonString = jsonEncode(favMovList.map((e) => e.toJson()).toList());
    print(jsonString);

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(favKey, jsonString);
  }

  Future<void> getStoredDBInFavList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? favString = prefs.getString(favKey);
    if (favString != null) {
      // Decode the JSON string into a List<dynamic>
      final List<dynamic> decodedList = jsonDecode(favString) as List<dynamic>;
      // Map each dynamic item to a MoviesModel object and return as a List<MoviesModel>
      List<MoviesModel> favList = decodedList.map((item) => MoviesModel.fromJson(item as Map<String, dynamic>)).toList();

      state = state.copyWith(
        favMovieList: favList
      );
    }
  }

  bool checkIfFavExist(MoviesModel movObj) {
    bool exists = state.favMovieList.any((item) => item.id == movObj.id);
    return exists;
  }
}
