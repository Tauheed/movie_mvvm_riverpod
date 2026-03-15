import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_provider.dart';

import '../../../constants/app_icons.dart';
import '../provider/favorite_provider.dart';
import '../widgets/movies_widget.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Movies"),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(moviesProvider.notifier).favoriteClearAll();
              ref.read(favoriteProvider.notifier).clearAllFavorite();
            },
            icon: const Icon(AppIcons.deleteIcon, color: Colors.red),
          ),
        ],
      ),
      body: Consumer(
        builder: (context, WidgetRef ref, child) {
          final watch = ref.watch(favoriteProvider);
          return ListView.builder(
            itemCount: watch.favoriteList.length,
            itemBuilder: (context, index) {
              return MoviesWidget(
                movieObj: watch.favoriteList[index],
                tappedMovie: () {
                },
                favBtnTapped: () {
                  ref
                      .read(moviesProvider.notifier)
                      .favoriteSelectUnselect(watch.favoriteList[index]);
                  ref
                      .read(favoriteProvider.notifier)
                      .selectUnselctFavorite(watch.favoriteList[index], false);
                },
              );
            },
          );
        },
      ),
    );
  }
}
