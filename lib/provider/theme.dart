import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color primaryPurple = Color(0xFF742B88);

/// ---------- TEXT THEMES ----------
final lightTextTheme = GoogleFonts.latoTextTheme(
  ThemeData.light().textTheme,
).apply(
  bodyColor: const Color(0xFF333333),
  displayColor: const Color(0xFF333333),
);

final darkTextTheme = GoogleFonts.latoTextTheme(
  ThemeData.dark().textTheme,
).apply(
  bodyColor: Colors.white,
  displayColor: Colors.white,
);


/// ===================================================================
///                         LIGHT THEME
/// ===================================================================
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: primaryPurple,

  colorScheme: const ColorScheme.light(
    primary: primaryPurple,
    secondary: Color(0xFF1E8540),
    background: Color(0xFFF7F7F7),
    surface: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onBackground: Color(0xFF333333),
    onSurface: Color(0xFF333333),
  ),

  scaffoldBackgroundColor: const Color(0xFFF7F7F7),
  textTheme: lightTextTheme,

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    iconTheme: const IconThemeData(color: primaryPurple),
    titleTextStyle: lightTextTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.bold,
      color: primaryPurple,
    ),
    elevation: 0,
  ),

  cardColor: Colors.white,
  dialogBackgroundColor: Colors.white,

  iconTheme: const IconThemeData(color: primaryPurple),

  // Divider
  dividerColor: Colors.grey,

  // BottomSheet
  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: Colors.white,
  ),

  // ListTile
  listTileTheme: const ListTileThemeData(
    iconColor: primaryPurple,
    textColor: Color(0xFF333333),
  ),

  // Buttons
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryPurple,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: primaryPurple),
      foregroundColor: primaryPurple,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  ),

  switchTheme: SwitchThemeData(
    thumbColor: MaterialStateProperty.all(primaryPurple),
    trackColor: MaterialStateProperty.all(primaryPurple.withOpacity(0.4)),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey.shade400),
      borderRadius: BorderRadius.circular(10),
    ),
  ),
);


/// ===================================================================
///                         DARK THEME
/// ===================================================================
final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: primaryPurple,

  colorScheme: const ColorScheme.dark(
    primary: primaryPurple,
    secondary: Color(0xFF1E8540),
    background: Color(0xFF121212),
    surface: Color(0xFF1E1E1E),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onBackground: Colors.white,
    onSurface: Colors.white,
  ),

  scaffoldBackgroundColor: const Color(0xFF121212),
  textTheme: darkTextTheme,

  appBarTheme: AppBarTheme(
    backgroundColor: const Color(0xFF1E1E1E),
    iconTheme: const IconThemeData(color: Colors.white),
    titleTextStyle: darkTextTheme.titleLarge?.copyWith(
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    elevation: 0,
  ),

  cardColor: const Color(0xFF1E1E1E),
  dialogBackgroundColor: const Color(0xFF1E1E1E),

  iconTheme: const IconThemeData(color: Colors.white),

  dividerColor: Colors.white24,

  bottomSheetTheme: const BottomSheetThemeData(
    backgroundColor: Color(0xFF1E1E1E),
  ),

  listTileTheme: const ListTileThemeData(
    iconColor: Colors.white,
    textColor: Colors.white,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryPurple,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: const BorderSide(color: Colors.white),
      foregroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  ),

  switchTheme: SwitchThemeData(
    thumbColor: MaterialStateProperty.all(primaryPurple),
    trackColor: MaterialStateProperty.all(primaryPurple.withOpacity(0.4)),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF1E1E1E),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white24),
      borderRadius: BorderRadius.circular(10),
    ),
  ),
);
