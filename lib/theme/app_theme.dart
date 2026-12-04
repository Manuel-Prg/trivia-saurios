import 'package:flutter/material.dart';

class AppColors {
  // Océano profundo (fondo)
  static const abyss = Color(0xFF03161F);
  static const deep = Color(0xFF07293A);
  static const deepTeal = Color(0xFF0B3A44);

  // Flip7: teal principal
  static const teal = Color(0xFF2BA8A2);
  static const tealLight = Color(0xFF3CC4BD);
  static const tealDark = Color(0xFF1E8C86);
  static const tealBg = Color(0xFFE8F6F5);

  // Flip7: dorado
  static const gold = Color(0xFFFFD23F);
  static const goldLight = Color(0xFFFFE47A);
  static const goldDark = Color(0xFFE6B800);

  // Flip7: coral
  static const coral = Color(0xFFEF6C4A);
  static const coralLight = Color(0xFFFF8A6A);
  static const coralDark = Color(0xFFD45233);

  // Flip7: superficies cálidas
  static const cream = Color(0xFFFFF8E7);
  static const skyBlue = Color(0xFF5DADE2);
  static const surface = Color(0xFFEFF8F7);

  // Paleta original conservada
  static const foam = Color(0xFFBFE3DC);
  static const bone = Color(0xFFF6ECDC);
  static const sand = Color(0xFFE4C89A);
  static const amber = Color(0xFFE9B44C);
  static const moss = Color(0xFF27AE60);
  static const blood = Color(0xFFE74C3C);
  static const ink = Color(0xFF20303A);
}

class AppGlows {
  static List<BoxShadow> card(double s) => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.18),
      offset: Offset(0, 4 * s),
      blurRadius: 16 * s,
    ),
  ];

  static List<BoxShadow> tealGlow(double s, {double alpha = 0.30}) => [
    BoxShadow(
      color: AppColors.teal.withValues(alpha: alpha),
      offset: Offset(0, 4 * s),
      blurRadius: 20 * s,
    ),
  ];

  static List<BoxShadow> goldGlow(double s, {double alpha = 0.40}) => [
    BoxShadow(
      color: AppColors.gold.withValues(alpha: alpha),
      offset: Offset(0, 4 * s),
      blurRadius: 22 * s,
    ),
  ];

  static List<BoxShadow> coralGlow(double s, {double alpha = 0.35}) => [
    BoxShadow(
      color: AppColors.coral.withValues(alpha: alpha),
      offset: Offset(0, 4 * s),
      blurRadius: 20 * s,
    ),
  ];

  static List<BoxShadow> greenGlow(double s, {double alpha = 0.35}) => [
    BoxShadow(
      color: AppColors.moss.withValues(alpha: alpha),
      offset: Offset(0, 4 * s),
      blurRadius: 20 * s,
    ),
  ];
}

double sc(BuildContext context, double base) {
  final width = MediaQuery.sizeOf(context).width;
  final factor = (width / 1280).clamp(0.85, 3.0).toDouble();
  return base * factor;
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: 'Archer',
  );
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.abyss,
    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.gold,
      secondary: AppColors.teal,
      surface: AppColors.deep,
      error: AppColors.blood,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.ink,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        shape: const StadiumBorder(),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        shape: const StadiumBorder(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.cream,
        side: BorderSide(color: AppColors.cream.withValues(alpha: 0.45)),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        shape: const StadiumBorder(),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.gold,
      linearTrackColor: Colors.white.withValues(alpha: 0.10),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: AppColors.foam),
    ),
  );
}
