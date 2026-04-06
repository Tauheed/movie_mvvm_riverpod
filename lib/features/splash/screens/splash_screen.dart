import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/favorite_provider.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_provider.dart';

import '../../../services/route/route_constants.dart';
import '../widgets/app_error_widget.dart';

final intializeMovieProvider = FutureProvider((ref) async {
  await Future.microtask(() async {
    await ref.read(moviesProvider.notifier).fetchMovies();
    // await ref.read(favoriteProvider.notifier).getStoredDBInFavList();
  });
});

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final watchObj = ref.watch(intializeMovieProvider);
    return Scaffold(
      body: watchObj.when(
        data: (_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            GoRouter.of(
              context,
            ).pushReplacementNamed(RouteConstants.moviePath, extra: false);
          });
      
          return SizedBox.shrink();
        },
        error: (e, _) {
          return AppErrorWidget(
            errorText: "errorText",
            retryFunction: () => ref.refresh(intializeMovieProvider)
          );
        },
        loading: () {
          return const CircularProgressIndicator.adaptive();
        },
      ),
    );
    // return Scaffold(
    //   body: AppErrorWidget(
    //     errorText: "errorText",
    //     retryFunction: () {
    //       GoRouter.of(
    //         context,
    //       ).pushReplacementNamed(RouteConstants.moviePath, extra: false);
    //     },
    //   ),
    // );
  }

  //TODO: Need to fetch data and automatically navigate to Movie screen if Success
  void navigateToMovieScreen() {}
}
