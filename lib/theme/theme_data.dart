
import 'package:material_ui/material_ui.dart';

// APPLICATION COLORS

class AppColors {
  static const purple = Color(0xFF5E35B1);
  static const purpleDark = Color(0xFF4527A0);
  static const purpleLight = Color(0xFFEDE7F6);

  static const background = Color(0xFFF9F7FC);
  static const muted = Color(0xFF77717F);

  static const green = Color(0xFF2E7D32);
  static const amberText = Color(0xFFB7791F);
  static const red = Color(0xFFD92D30);
}

// APPLICATION TEXT STYLES

class AppText {
  static const heading = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.purpleDark,
  );

  static const title = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: Color(0xFF202027),
  );

  static const bold = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Color(0xFF202027),
  );

  static const subtitle = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 15,
    height: 1.3,
    color: AppColors.muted,
  );

  static const small = TextStyle(
    fontFamily: 'OpenSans',
    fontSize: 12,
    color: AppColors.muted,
  );
}


ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    primaryColor: AppColors.purple,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: 'OpenSans',

    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.purple,
      primary: AppColors.purple,
    ),

    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.purpleDark,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'OpenSans',
        fontSize: 20,
        color: AppColors.purpleDark,
        fontWeight: FontWeight.bold,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),
        textStyle: const TextStyle(
          fontFamily: 'OpenSans',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    bottomNavigationBarTheme:
        const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.purple,
      unselectedItemColor: AppColors.muted,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.bold,
        fontSize: 13,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
    ),
  );
}
