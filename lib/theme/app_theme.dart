import 'package:material_ui/material_ui.dart';

/// Kid-safe, bright, portrait-first design tokens for Chinnari Chaduvu.
class AppColors {
  static const Color background = Color(0xFFFFF8E7);
  static const Color surface = Colors.white;
  static const Color textDark = Color(0xFF2B213A);
  static const Color textMuted = Color(0xFF6B5E7B);

  static const Color primary = Color(0xFFFF7A00);
  static const Color ukg = Color(0xFF26B8A6);
  static const Color class1 = Color(0xFF5C6BF5);

  static const Color maths = Color(0xFFFF8C42);
  static const Color english = Color(0xFF3FA9F5);
  static const Color evs = Color(0xFF4CAF50);
  static const Color telugu = Color(0xFFF4A900);
  static const Color hindi = Color(0xFFEC407A);

  static const Color starGold = Color(0xFFFFD600);
  static const Color starGoldDark = Color(0xFFE0A800);
  static const Color success = Color(0xFF2EBD59);
  static const Color retry = Color(0xFFFF7043);
  static const Color askAi = Color(0xFF8E54E9);
  static const Color parent = Color(0xFF455A64);
}

class AppTheme {
  static const List<String> _teluguFallback = ['NotoSansTelugu'];

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      fontFamilyFallback: _teluguFallback,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
        surface: AppColors.surface,
      ),
      scaffoldBackgroundColor: AppColors.background,
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.textDark,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          fontFamilyFallback: _teluguFallback,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      textTheme: base.textTheme.copyWith(
        displaySmall: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w900,
          color: AppColors.textDark,
          height: 1.25,
          fontFamilyFallback: _teluguFallback,
        ),
        headlineMedium: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
          height: 1.3,
          fontFamilyFallback: _teluguFallback,
        ),
        titleLarge: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
          height: 1.35,
          fontFamilyFallback: _teluguFallback,
        ),
        bodyLarge: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
          height: 1.5,
          fontFamilyFallback: _teluguFallback,
        ),
        bodyMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
          height: 1.4,
          fontFamilyFallback: _teluguFallback,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: Colors.orange.shade200, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: Colors.orange.shade200, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: AppColors.askAi, width: 2.5),
        ),
      ),
    );
  }
}
