import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../services/route/route_constants.dart';
import '../widgets/app_error_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppErrorWidget(
        errorText: "errorText",
        retryFunction: () {
          GoRouter.of(
            context,
          ).pushReplacementNamed(RouteConstants.moviePath, extra: false);
        },
      ),
    );
  }

  //TODO: Need to fetch data and automatically navigate to Movie screen if Success
  void navigateToMovieScreen() {}
}
