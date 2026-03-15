import 'dart:convert';

import 'package:flutter_riverpod/legacy.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/favorite_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoriteProvider = StateNotifierProvider<FavoriteProvider, FavoriteState>(
      (_) => FavoriteProvider(),
);

class FavoriteProvider extends StateNotifier<FavoriteState>{
  FavoriteProvider() : super(FavoriteState());

  final String favKey = "FavoriteKey";

  void selectUnselctFavorite(MoviesModel movieObj, bool isFavorite) {

    if (isFavorite) {
      state = state.copyWith(
          favoriteList: [...state.favoriteList, movieObj]
      );
      //saveFavoriteInDB(); // Store favorite into sharedPre to fetch later when restrat the app.
    } else {
      state.favoriteList.remove(movieObj);
      state = state.copyWith(
        favoriteList: state.favoriteList
      );
    }
  }


  void clearAllFavorite() {
    state = state.copyWith(
      favoriteList: []
    );
  }
}