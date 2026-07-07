import 'package:flutter/material.dart';
import 'package:ywda/core/theme/colors.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryDark),
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: AppColors.snackBarBackground,
        ),
        appBarTheme: const AppBarTheme(
          foregroundColor: AppColors.black,
          backgroundColor: AppColors.scaffoldBackground,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.bottomNavBackground,
          unselectedItemColor: AppColors.black,
          selectedItemColor: AppColors.primary,
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStateProperty.all<OutlinedBorder>(
              const RoundedRectangleBorder(
                borderRadius: BorderRadiusDirectional.all(Radius.circular(10)),
              ),
            ),
            backgroundColor: WidgetStateProperty.all<Color>(AppColors.primary),
            foregroundColor: WidgetStateProperty.all<Color>(AppColors.white),
          ),
        ),
      );
}
