import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_mvvm_riverpod/enums/theme_enum.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/favorite_provider.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_provider.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/theme_provider.dart';
import 'package:movie_mvvm_riverpod/features/movie/repository/movie_repository.dart';
import '../../../constants/app_icons.dart';
import '../../../services/route/route_constants.dart';
import '../widgets/movies_widget.dart';


class MovieScreen extends ConsumerStatefulWidget {
  const MovieScreen({super.key});

  @override
  ConsumerState<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends ConsumerState<MovieScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }
//
// class MovieScreen extends StatelessWidget {
//   MovieScreen({super.key});

  //   @override
  //   State<MovieScreen> createState() => _MovieScreenState();
  // }
  //
  // class _MovieScreenState extends State<MovieScreen> {

  // List<MoviesModel> movieList = [];
  //final ScrollController _scrollController = ScrollController();
  final ScrollController _scrollController = ScrollController(
    keepScrollOffset: true,
  );

  int pageCount = 1;

  /*
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getMovieData();
    _scrollController.addListener(_scrollListener);
  }

  void getMovieData() async{
    movieList = await MovieRepository().getMovieResponse(pageIndex: pageCount) ?? [];
    pageCount++;
    setState(() {
    });
  }
*/
  // void _scrollListener() async {
  //   if (_scrollController.position.pixels ==
  //       _scrollController.position.maxScrollExtent) {
  //     // User has reached the end of the list
  //     print("Reached the end of the scroll!");
  //     // Perform actions like loading more data here
  //     List<MoviesModel> newList =
  //         await MovieRepository().getMovieResponse(pageIndex: pageCount) ?? [];
  //     if (newList.length > 0) {
  //       movieList.addAll(newList);
  //       pageCount++;
  //       // setState(() {
  //       // });
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final watch = ref.watch(themeProvider);
    final watch2 = ref.watch(moviesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular Movies"),
        actions: [
          IconButton(
            onPressed: () {
              GoRouter.of(
                context,
              ).pushNamed(RouteConstants.favoritePath, extra: false);
            },
            icon: const Icon(AppIcons.favoriteIcon, color: Colors.red),
          ),

          IconButton(
                onPressed: () async {
                  //MovieRepository().getMovieResponse();
                  await ref.read(themeProvider.notifier).toggleTheme();
                },
                icon: Icon(
                  (watch == ThemeEnum.light)
                      ? AppIcons.lightMode
                      : AppIcons.darkMode,
                ),
              )
        ],
      ),
      // body: Consumer(
      //   builder: (context, WidgetRef ref, child) {
      //     final watch = ref.watch(moviesProvider);
      //     // final watch2 = ref.watch(favoriteProvider);
      //     if (watch.isLoading) {
      //       return const CircularProgressIndicator.adaptive();
      //     } else {
      //       return NotificationListener<ScrollEndNotification>(
      //         onNotification: (ScrollEndNotification scrollEnd) {
      //           if (scrollEnd.metrics.pixels ==
      //                   scrollEnd.metrics.maxScrollExtent &&
      //               !watch.isLoading) {
      //             print('Reached the bottom (end)');
      //             // Perform actions, e.g., load more data
      //             ref.read(moviesProvider.notifier).fetchMovies();
      //             return true;
      //           }
      //           return false;
      //         },
      //         child: ListView.builder(
      //           key: const PageStorageKey<String>(
      //             'uniqueListKey',
      //           ), // Add a unique key
      //           //controller: _scrollController,
      //           itemCount: watch.movieList.length + 1,
      //           itemBuilder: (context, index) {
      //             if (index < watch.movieList.length) {
      //
      //               MoviesModel movObj = watch.movieList[index];
      //               if (ref.read(moviesProvider.notifier).checkIfFavExist(movObj)) {
      //                 movObj.isFavorite = true;
      //               }
      //
      //               return MoviesWidget(
      //                 movieObj: movObj,//watch.movieList[index],
      //                 tappedMovie: () {
      //                   ref.read(moviesProvider.notifier).selectedMovie(movObj);
      //                   GoRouter.of(context).pushNamed(
      //                     RouteConstants.movieDetailPath
      //                   );
      //                 },
      //                 favBtnTapped: () {
      //                   ref.read(moviesProvider.notifier)
      //                       .favoriteSelectUnselect(movObj);
      //                   ref.read(moviesProvider.notifier).getFavoriteList();
      //                 },
      //               );
      //             } else {
      //               return const CircularProgressIndicator.adaptive();
      //             }
      //           },
      //         ),
      //       );
      //     }
      //   },
      // ),

      body: NotificationListener<ScrollEndNotification>(
          onNotification: (ScrollEndNotification scrollEnd) {
            if (scrollEnd.metrics.pixels ==
                scrollEnd.metrics.maxScrollExtent &&
                !watch2.isLoading) {
              print('Reached the bottom (end)');
              // Perform actions, e.g., load more data
              ref.read(moviesProvider.notifier).fetchMovies();
              return true;
            }
            return false;
          },
          child: ListView.builder(
            key: const PageStorageKey<String>(
              'uniqueListKey',
            ), // Add a unique key
            //controller: _scrollController,
            itemCount: watch2.movieList.length + 1,
            itemBuilder: (context, index) {
              if (index < watch2.movieList.length) {

                MoviesModel movObj = watch2.movieList[index];
                if (ref.read(moviesProvider.notifier).checkIfFavExist(movObj)) {
                  movObj.isFavorite = true;
                }

                return MoviesWidget(
                  movieObj: movObj,//watch.movieList[index],
                  tappedMovie: () {
                    ref.read(moviesProvider.notifier).selectedMovie(movObj);
                    GoRouter.of(context).pushNamed(
                        RouteConstants.movieDetailPath
                    );
                  },
                  favBtnTapped: () {
                    ref.read(moviesProvider.notifier)
                        .favoriteSelectUnselect(movObj);
                    ref.read(moviesProvider.notifier).getFavoriteList();
                  },
                );
              } else {
                return const CircularProgressIndicator.adaptive();
              }
            },
          ),
        ));
      }
}
