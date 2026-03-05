import 'package:movie_mvvm_riverpod/features/movie/repository/movie_repository.dart';

class GenreUtil {

static List<String> genreUtilFunction(List<int> genreIds) {
  final repo = MovieRepository();
  List<String> genreNames = [];
  for (var id in genreIds) {
    for (var genre in repo.genreList) {
      if (id == genre.id) {
        genreNames.add(genre.name ?? 'Unknown');
      }
    }
  }
  return genreNames;
}
}