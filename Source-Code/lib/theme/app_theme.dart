import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const navy = Color(0xFF0F2747);
  static const navySurface = Color(0xFF17365D);
  static const white = Color(0xFFFFFFFF);
  static const lightGreen = Color(0xFFA8E6CF);
  static const lightGreenDeep = Color(0xFF2E7D5B);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: navy,
          onPrimary: white,
          primaryContainer: Color(0xFFE6EEF7),
          onPrimaryContainer: navy,
          secondary: lightGreenDeep,
          onSecondary: white,
          secondaryContainer: lightGreen,
          onSecondaryContainer: navy,
          surface: white,
          onSurface: Color(0xFF132238),
          onSurfaceVariant: Color(0xFF516278),
          outline: Color(0xFFD0DAE5),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: const CardThemeData(
          color: white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            side: BorderSide(color: Color(0xFFE1E8F0)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: navy,
            foregroundColor: white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: navy,
            side: const BorderSide(color: navy),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: white,
          indicatorColor: lightGreen,
          elevation: 2,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD0DAE5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD0DAE5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: navy, width: 1.5),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: lightGreen,
          onPrimary: navy,
          primaryContainer: navySurface,
          onPrimaryContainer: white,
          secondary: lightGreen,
          onSecondary: navy,
          secondaryContainer: Color(0xFF1E4D3B),
          onSecondaryContainer: lightGreen,
          surface: Color(0xFF0E1B2B),
          onSurface: white,
          onSurfaceVariant: Color(0xFFB3C2D1),
          outline: Color(0xFF284260),
        ),
        scaffoldBackgroundColor: const Color(0xFF0A1420),
        cardTheme: const CardThemeData(
          color: Color(0xFF112136),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF0E1B2B),
          indicatorColor: Color(0xFF1E4D3B),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF112136),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF284260)),
          ),
        ),
      );
}
