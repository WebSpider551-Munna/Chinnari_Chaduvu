import 'package:material_ui/material_ui.dart';

/// Warm golden lion-cub buddy design tokens for Study Buddy ("Learn with fun").
class AppColors {
  static const Color background = Color(0xFFFFF7E0); // Sunny honey cream
  static const Color surface = Colors.white;
  static const Color textDark = Color(0xFF3A2314); // Warm cub cocoa
  static const Color textMuted = Color(0xFF765744);

  static const Color primary = Color(0xFFFF961A); // Golden lion mane orange
  static const Color primaryDark = Color(0xFFD97200);
  static const Color ukg = Color(0xFF1CB8A6); // Cub #1 bright teal scarf
  static const Color class1 = Color(0xFF3B82F6); // Cub #2 sunny blue cap

  static const Color maths = Color(0xFFFF8A24);
  static const Color english = Color(0xFF2EA4F2);
  static const Color evs = Color(0xFF39B55C);
  static const Color telugu = Color(0xFFF4A900);
  static const Color hindi = Color(0xFFEC407A);

  static const Color starGold = Color(0xFFFFD600);
  static const Color starGoldDark = Color(0xFFE09F00);
  static const Color streakFlame = Color(0xFFFF6D00);
  static const Color highlightYellow = Color(0xFFFFF1A8);
  static const Color success = Color(0xFF2EBD59);
  static const Color retry = Color(0xFFFF6B47);
  static const Color askAi = Color(0xFF7E57C2);
  static const Color parent = Color(0xFF5D4037);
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
          borderSide: BorderSide(color: Colors.amber.shade300, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(color: Colors.amber.shade300, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: AppColors.primary, width: 2.5),
        ),
      ),
    );
  }
}
