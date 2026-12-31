import 'package:material_ui/material_ui.dart';

/// Semantic disaster-safety palette for consistent risk communication.
abstract final class SafetyColors {
  static const Color primarySlate = Color(0xFF1B3A4B);
  static const Color accentAmber = Color(0xFFD97706);

  static const Color riskSafe = Color(0xFF15803D);
  static const Color riskCaution = Color(0xFFD97706);
  static const Color riskHigh = Color(0xFFEA580C);
  static const Color riskCritical = Color(0xFFB91C1C);

  static const Color lightBackground = Color(0xFFF4F6F8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF0F171E);
  static const Color darkSurface = Color(0xFF17222B);
}

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SafetyColors.primarySlate,
          secondary: SafetyColors.accentAmber,
          error: SafetyColors.riskCritical,
          brightness: Brightness.light,
          surface: SafetyColors.lightSurface,
        ),
        scaffoldBackgroundColor: SafetyColors.lightBackground,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 1,
          backgroundColor: SafetyColors.lightBackground,
          foregroundColor: SafetyColors.primarySlate,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: SafetyColors.lightSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.shade200),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          elevation: 2,
          indicatorShape: StadiumBorder(),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          labelType: NavigationRailLabelType.all,
          backgroundColor: SafetyColors.lightSurface,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SafetyColors.primarySlate,
          secondary: SafetyColors.accentAmber,
          error: SafetyColors.riskCritical,
          brightness: Brightness.dark,
          surface: SafetyColors.darkSurface,
        ),
        scaffoldBackgroundColor: SafetyColors.darkBackground,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 1,
          backgroundColor: SafetyColors.darkBackground,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          color: SafetyColors.darkSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF243442)),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          elevation: 2,
          indicatorShape: StadiumBorder(),
        ),
        navigationRailTheme: const NavigationRailThemeData(
          labelType: NavigationRailLabelType.all,
          backgroundColor: SafetyColors.darkSurface,
        ),
      );
}
