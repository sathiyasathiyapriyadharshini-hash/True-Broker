import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


const Color _primaryPurple = Color(0xFF742B88);

final lightTextTheme = GoogleFonts.latoTextTheme().apply(
  bodyColor: const Color(0xFF444444),
  displayColor: const Color(0xFF444444),
);

final darkTextTheme = GoogleFonts.latoTextTheme(ThemeData.dark().textTheme).apply(
  bodyColor: Colors.white,
  displayColor: Colors.white,
);


final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: _primaryPurple,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,

    iconTheme: const IconThemeData(color: _primaryPurple),
    titleTextStyle: lightTextTheme.titleLarge?.copyWith(fontSize: 20),
    elevation: 2,
    shadowColor: _primaryPurple,
  ),
  textTheme: lightTextTheme,

  iconTheme: const IconThemeData(color: _primaryPurple),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return _primaryPurple;
      }
      return Colors.grey[300];
    }),
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return _primaryPurple.withOpacity(0.5);
      }
      return Colors.grey[500];
    }),
  ),
  cardColor: Colors.white,
  shadowColor: Colors.black,
  dialogBackgroundColor: Colors.white,
);


final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: _primaryPurple,
  scaffoldBackgroundColor: Colors.grey[900],
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.grey[850],

    iconTheme: const IconThemeData(color: Colors.white),
    titleTextStyle: darkTextTheme.titleLarge?.copyWith(fontSize: 20),
    elevation: 2,
    shadowColor: Colors.black,
  ),
  textTheme: darkTextTheme,

  iconTheme: const IconThemeData(color: Colors.white),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Colors.grey[700];
    }),
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return _primaryPurple.withOpacity(0.5);
      }
      return Colors.grey[800];
    }),
  ),
  cardColor: Colors.grey[850],
  shadowColor: Colors.white,
  dialogBackgroundColor: Colors.grey[800],
);