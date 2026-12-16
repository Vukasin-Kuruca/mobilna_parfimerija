import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobilna_parfimerija/consts/app_colors.dart';

class Styles {
  static ThemeData themeData({required bool isDark}) {
    final Color bg = isDark ? AppColors.brownDark : AppColors.brownLight;
    final Color surface =
        isDark ? AppColors.brownDarkSurface : AppColors.brownLightSurface;

    final scheme = ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: AppColors.babyBlue,
      onPrimary: AppColors.ink,
      secondary: AppColors.cream,
      onSecondary: AppColors.ink,
      error: const Color(0xFFFFB4A8),
      onError: AppColors.ink,
      surface: surface,
      onSurface: AppColors.cream,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
    );

    return base.copyWith(
      cardColor: AppColors.cream,
      textTheme: GoogleFonts.jostTextTheme(base.textTheme).apply(
        bodyColor: AppColors.cream,
        displayColor: AppColors.cream,
      ),
      dividerColor: AppColors.cream.withOpacity(0.18),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: AppColors.cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: GoogleFonts.cormorantGaramond(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.cream,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: AppColors.babyBlue,
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.jost(fontSize: 12, color: AppColors.cream),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          return IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.ink
                : AppColors.cream,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cream.withOpacity(0.12),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        hintStyle: TextStyle(color: AppColors.cream.withOpacity(0.6)),
        prefixIconColor: AppColors.cream,
        suffixIconColor: AppColors.cream,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(30),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.babyBlue, width: 1.5),
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.babyBlue,
          foregroundColor: AppColors.ink,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: const StadiumBorder(),
          textStyle:
              GoogleFonts.jost(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.cream,
        contentTextStyle: GoogleFonts.jost(color: AppColors.ink, fontSize: 15),
        actionTextColor: AppColors.brownDarkSurface,
      ),
    );
  }
}