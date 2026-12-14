// app_theme.dart
// Dark theme for the app.

// Import Flutter material.
import 'package:material_ui/material_ui.dart';

class AppTheme
{
  static const Color background = Color( 0xFF121212 );
  static const Color surface = Color( 0xFF16161C );
  static const Color primary = Color( 0xFF3F51B5 );

  static Color ink( BuildContext context, [ double alpha = 1.0 ] )
  {
    return Theme.of( context ).colorScheme.onSurface.withValues( alpha: alpha );
  }

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,

    colorScheme: const ColorScheme.dark(
      primary: primary,
      onPrimary: Colors.white,
      surface: background,
      onSurface: Colors.white,
    ),

    textTheme: const TextTheme(
      displaySmall: TextStyle(
        fontSize: 44.0,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.6,
        height: 1.15,
      ),
      headlineMedium: TextStyle(
        fontSize: 32.0,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.6,
        height: 1.15,
      ),
      headlineSmall: TextStyle(
        fontSize: 28.0,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.4,
        height: 1.2,
      ),
      titleLarge: TextStyle(
        fontSize: 20.0,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      titleSmall: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        fontSize: 16.0,
        height: 1.6,
      ),
      bodyMedium: TextStyle(
        fontSize: 15.0,
        height: 1.6,
      ),
      bodySmall: TextStyle(
        fontSize: 14.0,
        height: 1.55,
      ),
      labelLarge: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        fontSize: 13.0,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: TextStyle(
        fontSize: 12.0,
        fontWeight: FontWeight.w600,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        side: BorderSide( color: Colors.white.withValues( alpha: 0.28 ) ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular( 10.0 ),
        ),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular( 8.0 ),
        ),
        textStyle: const TextStyle( fontSize: 14.0, fontWeight: FontWeight.w600 ),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
      ),
    ),
  );
}
