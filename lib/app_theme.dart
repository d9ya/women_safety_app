
import 'package:material_ui/material_ui.dart';



class AppColors {
  static const purple = Color(0xFF5E35B1);
  static const purpleDark = Color(0xFF4527A0);
  static const purpleLight = Color(0xFFEDE7F6);
  static const background = Color(0xFFF9F7FC);
  static const text = Color(0xFF1A1A1F);
  static const muted = Color(0xFF666070);
  static const hint = Color(0xFF9A95A3);
  static const border = Color(0xFFCFCAD6);
  static const divider = Color(0xFFE6E2EC);

  static const red = Color(0xFFD32F2F);
  static const redDark = Color(0xFFB71C1C);
  static const redLight = Color(0xFFFFEBEE);
  static const redhalo = Color(0xFFF4C7C3);

  static const green = Color(0xFF2E7D32);
  static const amber = Colors.amber;
  static const amberLight = Colors.amberAccent;
  static const amberText = Color(0xFF6B4E00);

  static const map = Color(0xFFE2EBE2);
  static const callDark = Color(0xFF1E1B2E);
}

class AppText {
  static const title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.text,
  );

  static const subtitle = TextStyle(
    fontSize: 16,
    color: AppColors.muted,
    height: 1.3,
  );

  static const label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.muted,
  );

  static const bold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.text,
  );

  static const small = TextStyle(
    fontSize: 13,
    color: AppColors.muted,
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.purple,
      primary: AppColors.purple,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      foregroundColor: AppColors.text,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.purpleLight,
    ),
  );
}
