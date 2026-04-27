import 'package:flutter/material.dart';
import 'package:flutter_batch13/presentation/home/screen/home_screen.dart';
import 'package:flutter_batch13/presentation/youtube/youtube_screen.dart';

import 'core/app_colors.dart';
//import 'package:food_recipe_list/screen/recipe_list_screen.dart';
//import 'screens/recipe_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(colorScheme: .dark(primary:AppColors.youtubePrimary,
      surface:AppColors.surfaceDark,
      ),scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.backgroundDark,)),
      home: HomeScreen(),
    );
  }
}