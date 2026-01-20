import 'package:flutter/material.dart';

class AppTheme {

  static const Color primary =  Color.fromARGB(255, 250, 18, 42);

  static final ThemeData lightheme = ThemeData.light().copyWith(
    primaryColor: Colors.redAccent,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 20,
          foregroundColor: Colors.red,
        ),
  );
}