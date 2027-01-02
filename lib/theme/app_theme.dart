import 'package:material_ui/material_ui.dart';

/// Study Buddy — Modern Learning Dashboard design system.
class AppColors {
  // Brand
  static const Color background = Color(0xFFFFF9EF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF493323);
  static const Color textMuted = Color(0xFF887665);
  static const Color primary = Color(0xFFF59E0B);
  static const Color primaryDark = Color(0xFFD97706);

  // Learning cards
  static const Color mint = Color(0xFFDDF5E9);
  static const Color sky = Color(0xFFDCEEFF);
  static const Color lavender = Color(0xFFEEE6FF);
  static const Color peach = Color(0xFFFFE8D6);

  // Existing subject colours
  static const Color ukg = Color(0xFF1CB8A6);
  static const Color class1 = Color(0xFF3B82F6);
  static const Color maths = Color(0xFFFF8A24);
  static const Color english = Color(0xFF2EA4F2);
  static const Color evs = Color(0xFF39B55C);
  static const Color telugu = Color(0xFFF4A900);
  static const Color hindi = Color(0xFFEC407A);

  // Existing feature colours
  static const Color starGold = Color(0xFFFFD600);
  static const Color starGoldDark = Color(0xFFE09F00);
  static const Color streakFlame = Color(0xFFFF6D00);
  static const Color highlightYellow = Color(0xFFFFF1A8);
  static const Color success = Color(0xFF2EBD59);
  static const Color retry = Color(0xFFFF6B47);
  static const Color askAi = Color(0xFF7E57C2);
  static const Color parent = Color(0xFF5D4037);

  // UI
  static const Color border = Color(0xFFF0E6D9);
  static const Color progressTrack = Color(0xFFEDE4D8);
}

class AppTheme {
  AppTheme._();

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
        centerTitle: false,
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
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: AppColors.border),
        ),
      ),
      textTheme: base.textTheme.copyWith(
        displaySmall: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w900,
          color: AppColors.textDark,
          height: 1.2,
          fontFamilyFallback: _teluguFallback,
        ),
        headlineMedium: const TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
          height: 1.25,
          fontFamilyFallback: _teluguFallback,
        ),
        titleLarge: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.w800,
          color: AppColors.textDark,
          fontFamilyFallback: _teluguFallback,
        ),
        titleMedium: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
          fontFamilyFallback: _teluguFallback,
        ),
        bodyLarge: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w500,
          color: AppColors.textDark,
          height: 1.5,
          fontFamilyFallback: _teluguFallback,
        ),
        bodyMedium: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
          height: 1.45,
          fontFamilyFallback: _teluguFallback,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        elevation: 0,
        indicatorColor: AppColors.peach,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w800
                : FontWeight.w500,
            color: AppColors.textDark,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(52, 52),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
