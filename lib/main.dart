import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:movie_mvvm_riverpod/constants/app_theme.dart';
import 'package:movie_mvvm_riverpod/features/movie/screens/movie_screen.dart';

import 'services/route/route_config.dart';

void main() async{
  await dotenv.load(fileName: "assets/.env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: RouteConfig.router,
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      //home: const MovieScreen(),
    );
  }
}