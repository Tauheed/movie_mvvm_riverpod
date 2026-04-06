import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_provider.dart';

import '../../../constants/app_icons.dart';
import '../provider/favorite_provider.dart';
import '../widgets/movies_widget.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  // List<MoviesModel> movieList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // movieList = ref
    //     .read(moviesProvider)
    //     .movieList
    //     .where((item) => item.isFavorite == true)
    //     .toList();

    // ref.read(moviesProvider.notifier).getFavoriteList();
  }
  //   @override
  //   Widget build(BuildContext context) {
  //     return const Placeholder();
  //   }
  // }
  //
  // class FavoritesScreen extends ConsumerWidget {
  //   const FavoritesScreen({super.key});
  //final watch = ref.watch(favoriteProvider);

  @override
  Widget build(BuildContext context) {
    final watch = ref.watch(moviesProvider);

    //, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Movies"),
        actions: [
          IconButton(
            onPressed: () {
              //ref.read(moviesProvider.notifier).favoriteClearAll();
              ref.read(moviesProvider.notifier).clearAllFavorite();
              // ref.read(favoriteProvider.notifier).clearAllFavorite();
              ref.read(moviesProvider.notifier).getFavoriteList();
            },
            icon: const Icon(AppIcons.deleteIcon, color: Colors.red),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: watch.favMovieList.length, //watch.favoriteList.length,
        itemBuilder: (context, index) {
          return MoviesWidget(
            movieObj: watch.favMovieList[index], //watch.favoriteList[index],
            tappedMovie: () {},
            favBtnTapped: () {
              MoviesModel movObj = watch.favMovieList[index];
              ref.read(moviesProvider.notifier).favoriteSelectUnselect(movObj);
              ref.read(moviesProvider.notifier).getFavoriteList();

              // ref
              //     .read(favoriteProvider.notifier)
              //     .selectUnselctFavorite(
              //       ref.watch(favoriteProvider).favoriteList[index],
              //       false,
              //     );
            },
          );
        },
      ),
    );
  }
}
