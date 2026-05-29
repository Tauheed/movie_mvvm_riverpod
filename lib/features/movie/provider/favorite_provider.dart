// import 'dart:convert';
//
// import 'package:flutter_riverpod/legacy.dart';
// import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
// import 'package:movie_mvvm_riverpod/features/movie/provider/favorite_state.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// final favoriteProvider = StateNotifierProvider<FavoriteProvider, FavoriteState>(
//       (_) => FavoriteProvider(),
// );
//
// class FavoriteProvider extends StateNotifier<FavoriteState>{
//   FavoriteProvider() : super(FavoriteState());
//
//   final String favKey = "FavoriteKey";
//
//   /*void selectUnselctFavorite(MoviesModel movieObj, bool isFavorite) {
//
//     if (isFavorite) {
//       state = state.copyWith(
//           favoriteList: [...state.favoriteList, movieObj]
//       );
//       saveFavoriteInDB(); // Store favorite into sharedPre to fetch later when restrat the app.
//     } else {
//       state.favoriteList.remove(movieObj);
//       state = state.copyWith(
//         favoriteList: state.favoriteList
//       );
//     }
//   }*/
//
//   /*void saveFavoriteInDB() async {
//     List<MoviesModel> favMovList = state.favoriteList;
//     String jsonString = jsonEncode(favMovList.map((e) => e.toJson()).toList());
//     print(jsonString);
//
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     await prefs.setString(favKey, jsonString);
//   }
//
//   Future<void> getStoredDBInFavList() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? favString = prefs.getString(favKey);
//     if (favString != null) {
//       // Decode the JSON string into a List<dynamic>
//       final List<dynamic> decodedList = jsonDecode(favString) as List<dynamic>;
//       // Map each dynamic item to a MoviesModel object and return as a List<MoviesModel>
//       final List<MoviesModel> userList = decodedList.map((item) => MoviesModel.fromJson(item as Map<String, dynamic>)).toList();
//
//       state = state.copyWith(
//           favoriteList: userList
//       );
//       //final Map<String, dynamic> userMap = jsonDecode(favString) as Map<String, dynamic>;
//       //List<MoviesModel> favMovList = [MoviesModel].fromJson(userMap);
//     }
//   }*/
//
//   /*void clearAllFavorite() {
//     state = state.copyWith(
//       favoriteList: []
//     );
//   }*/
// }