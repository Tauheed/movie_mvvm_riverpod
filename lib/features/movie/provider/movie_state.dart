import '../models/movies_model.dart';
import '../models/movies_genre.dart';

class MovieState {
  final int currentPageIndex;
  final List<MoviesModel> movieList;
  final List<MoviesModel> favMovieList;
  final List<MoviesGenre> movieGenreList;
  final bool isLoading;
  final String isFetchError;
  final MoviesModel? selectedMovie;

  MovieState({
    this.currentPageIndex = 1,
    this.movieList = const [],
    this.favMovieList = const [],
    this.movieGenreList = const [],
    this.isLoading = false,
    this.isFetchError = '',
    this.selectedMovie
  });

  MovieState copyWith({
    int? currentPageIndex,
    List<MoviesModel>? movieList,
    List<MoviesModel>? favMovieList,
    List<MoviesGenre>? movieGenreList,
    bool? isLoading,
    String? isFetchError,
    MoviesModel? selectedMovie
  }) {
    return MovieState(
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      movieList: movieList ?? this.movieList,
        favMovieList: favMovieList ?? this.favMovieList,
      movieGenreList: movieGenreList ?? this.movieGenreList,
      isLoading: isLoading ?? this.isLoading,
      isFetchError: isFetchError ?? this.isFetchError,
        selectedMovie: selectedMovie ?? this.selectedMovie
    );
  }
}
