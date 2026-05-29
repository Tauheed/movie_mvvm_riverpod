import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_mvvm_riverpod/constants/app_theme.dart';
import 'package:movie_mvvm_riverpod/enums/theme_enum.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/movie_provider.dart';
import 'package:movie_mvvm_riverpod/features/movie/provider/theme_provider.dart';

import 'services/route/route_config.dart';

void main() async {
  await dotenv.load(fileName: "assets/.env");
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themePro = ref.watch(themeProvider);
    ref.read(moviesProvider.notifier).getStoredDBInFavList();

    return MaterialApp.router(
      // showPerformanceOverlay: true,
      routerConfig: RouteConfig.router,
      title: 'Flutter Demo',
      theme: themePro == ThemeEnum.light
          ? AppTheme.lightTheme
          : AppTheme.darkTheme,
      //home: const MovieScreen(),
    );
  }
}
