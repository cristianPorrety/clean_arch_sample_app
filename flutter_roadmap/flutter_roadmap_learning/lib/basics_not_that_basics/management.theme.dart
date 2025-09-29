import 'package:flutter/material.dart';

var themeData = ThemeData(
  colorScheme:
      ColorScheme.fromSeed(seedColor: Colors.amber, primary: Colors.indigo),
);

var darkThemeData = ThemeData(
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepOrangeAccent,
        background: const Color(0xFF565656)),
    textTheme: const TextTheme(titleSmall: TextStyle(color: Colors.white)));
