import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_genre.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_state.dart';
import 'package:movie_mvvm_riverpod/features/movie/repository/movie_repository.dart';

final moviesProvider = StateNotifierProvider<MovieProvider, MovieState>(
  (_) => MovieProvider(),
);

class MovieProvider extends StateNotifier<MovieState> {
  MovieProvider() : super(MovieState());

  Future<void> fetchMovies() async {
    state = state.copyWith(isLoading: true);

    try {
      if (state.movieGenreList.isEmpty) {
        List<MoviesGenre> genreList = await MovieRepository().getMovieGenreResponse();
        state = state.copyWith(
          movieGenreList: genreList
        );
      }

      List<MoviesModel>? movieListArry =
          await MovieRepository().getMovieResponse(
            pageIndex: state.currentPageIndex,
          ) ?? [];

      state = state.copyWith(
        movieList: [...state.movieList, ...movieListArry],
        currentPageIndex: state.currentPageIndex + 1,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isFetchError: e.toString(), isLoading: false);
      rethrow;
    }
  }

  void getMovieList() async {
    //movieList = await MovieRepository().getMovieResponse();
    // notifyListeners();
  }
}
