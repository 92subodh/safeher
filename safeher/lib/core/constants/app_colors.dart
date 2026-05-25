import 'package:flutter/material.dart';

/// App-wide color constants for SafeHer
class AppColors {
  // Primary colors
  static const Color primary = Color(0xFFE91E63); // Pink
  static const Color primaryDark = Color(0xFFC2185B);
  static const Color primaryLight = Color(0xFFF8BBD9);
  
  // Secondary colors
  static const Color secondary = Color(0xFF9C27B0); // Purple
  static const Color secondaryDark = Color(0xFF7B1FA2);
  static const Color secondaryLight = Color(0xFFE1BEE7);
  
  // Accent colors
  static const Color accent = Color(0xFFFF5722); // Deep Orange
  static const Color accentDark = Color(0xFFE64A19);
  static const Color accentLight = Color(0xFFFFCCBC);
  
  // Safety colors
  static const Color emergency = Color(0xFFF44336); // Red
  static const Color warning = Color(0xFFFF9800); // Orange
  static const Color success = Color(0xFF4CAF50); // Green
  static const Color info = Color(0xFF2196F3); // Blue
  
  // Neutral colors
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE0E0E0);
  
  // Text colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textDisabled = Color(0xFF9E9E9E);
  
  // Status colors
  static const Color online = Color(0xFF4CAF50);
  static const Color offline = Color(0xFF9E9E9E);
  static const Color busy = Color(0xFFFF9800);
  static const Color away = Color(0xFF2196F3);
  
  // Location colors
  static const Color currentLocation = Color(0xFF2196F3);
  static const Color destination = Color(0xFF4CAF50);
  static const Color waypoint = Color(0xFFFF9800);
  static const Color dangerZone = Color(0xFFF44336);
  
  // Button colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = secondary;
  static const Color buttonSuccess = success;
  static const Color buttonWarning = warning;
  static const Color buttonDanger = emergency;
  static const Color buttonDisabled = Color(0xFFE0E0E0);
  
  // Input colors
  static const Color inputBorder = Color(0xFFE0E0E0);
  static const Color inputFocused = primary;
  static const Color inputError = emergency;
  static const Color inputSuccess = success;
  
  // Shadow colors
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowDark = Color(0x4D000000);
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, secondaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient emergencyGradient = LinearGradient(
    colors: [emergency, Color(0xFFD32F2F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Material color scheme
  static const MaterialColor materialPrimary = MaterialColor(
    0xFFE91E63,
    <int, Color>{
      50: Color(0xFFFCE4EC),
      100: Color(0xFFF8BBD9),
      200: Color(0xFFF48FB1),
      300: Color(0xFFF06292),
      400: Color(0xFFEC407A),
      500: Color(0xFFE91E63), // primary
      600: Color(0xFFD81B60),
      700: Color(0xFFC2185B),
      800: Color(0xFFAD1457),
      900: Color(0xFF880E4F),
    },
  );
}
