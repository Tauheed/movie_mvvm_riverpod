import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_mvvm_riverpod/features/movie/models/movies_model.dart';
import 'package:movie_mvvm_riverpod/features/movie/screens/favorites_screen.dart';
import 'package:movie_mvvm_riverpod/features/movie/screens/movie_details.dart';
import 'package:movie_mvvm_riverpod/features/movie/screens/movie_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import 'route_constants.dart';

final rootKey = GlobalKey<NavigatorState>();

class RouteConfig {
  // GoRouter configuration in case of user profile flow
  static final router = GoRouter(
    navigatorKey: rootKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        name: RouteConstants.splashPath,
        // Optional, add name to your routes. Allows you navigate by name instead of path
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        name: RouteConstants.moviePath,
        path: RouteConstants.moviePath,
        //builder: (context, state) => const LoginScreen(),
        pageBuilder: (context, state) {
          return NoTransitionPage(key: state.pageKey, child: MovieScreen());
        },
      ),

      GoRoute(
        name: RouteConstants.movieDetailPath,
        path: RouteConstants.movieDetailPath,
        //builder: (context, state) => const LoginScreen(),
        pageBuilder: (context, state) {
          return NoTransitionPage(
            key: state.pageKey,
            //child: MovieDetailsScreen(movieObj: state.extra as MoviesModel),
            child: MovieDetailsScreen(),
          );
        },
      ),

      GoRoute(
        name: RouteConstants.favoritePath,
        path: RouteConstants.favoritePath,
        //builder: (context, state) => const LoginScreen(),
        pageBuilder: (context, state) {
          return NoTransitionPage(key: state.pageKey, child: FavoritesScreen());
        },
      ),
    ],
  );
  // GoRoute(
  // name: RouteConstants.movieDetailPath,
  // path: '/TermsAndPrivacy',
  // // builder: (context, state) {
  // //   return TermsPrivacyScreen(type: state.extra as TermsPrivacyType);
  // // },
  // pageBuilder: (context, state) => MaterialPage(
  // fullscreenDialog: true,
  // child: MovieScreen(type: state.extra as TermsPrivacyType),
  // ),
  // // builder: (context, state) {
  // //   return TermsPrivacyScreen(type: state.extra as TermsPrivacyType);
  // // },
  // ),
}
