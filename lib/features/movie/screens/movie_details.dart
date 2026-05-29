import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../custom_widgets/cached_image_widget.dart';
import '../provider/favorite_provider.dart' show favoriteProvider;
import '../provider/movie_provider.dart';
import '../widgets/favorite_btn_widget.dart';
import '../widgets/genres_list_widget.dart';

class MovieDetailsScreen extends ConsumerWidget {
  const MovieDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watch = ref.watch(moviesProvider);
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              height: size.height * 0.45,
              width: double.infinity,
              child: CachedImageWidget(
                imgUrl: 'https://image.tmdb.org/t/p/w500/${watch.selectedMovie?.backdropPath}',
              ),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: size.height * 0.4,
                    // child: Container(color: Colors.red,),
                  ),
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 25),
                        child: Material(
                          borderRadius: BorderRadius.circular(20),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 25),
                                Text(
                                  watch.selectedMovie?.title ?? "Unknown",
                                  maxLines: 2,
                                  style: TextStyle(
                                    // color: Theme.of(context).textSelectionColor,
                                    fontSize: 28.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                const SizedBox(height: 5.0),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 20,
                                    ),
                                    SizedBox(width: 5),
                                    Text("${watch.selectedMovie?.voteAverage}/10"),
                                    Spacer(),
                                    Text(
                                      watch.selectedMovie?.releaseDate ?? "Unkwon",
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                const GenresListWidget(),
                                const SizedBox(height: 15),
                                Text(
                                  watch.selectedMovie?.overview ?? "Unknown",
                                  textAlign: TextAlign.justify,
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            shape: BoxShape.circle,
                          ),
                          child:Padding(
                            padding: EdgeInsets.all(6.0),
                            child: FavoriteBtnWidget(
                                isFavSelected: watch.selectedMovie?.isFavorite ?? false,
                                favTapped: () {
                                  if (watch.selectedMovie != null) {
                                    ref.read(moviesProvider.notifier)
                                        .favoriteSelectUnselect(
                                        watch.selectedMovie!);
                                    ref.read(moviesProvider.notifier).getFavoriteList();
                                    // ref.read(favoriteProvider.notifier)
                                    //     .selectUnselctFavorite(
                                    //     watch.selectedMovie!,
                                    //     watch.selectedMovie!.isFavorite);
                                  }
                                },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              top: 5,
              left: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const BackButton(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
