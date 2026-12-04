import 'package:flutter/material.dart';

import 'theme/theme_registry.dart';
import 'theme/theme_factory.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ThemeDemoApp());
}

class ThemeDemoApp extends StatefulWidget {
  const ThemeDemoApp({super.key});

  @override
  State<ThemeDemoApp> createState() => _ThemeDemoAppState();
}

class _ThemeDemoAppState extends State<ThemeDemoApp> {
  String _themeId = ThemeRegistry.defaultTheme.id;

  ThemeMode _themeMode = ThemeMode.system;

  void _changeTheme(String id) {
    setState(() {
      _themeId = id;
    });
  }

  void _changeThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedTheme = ThemeRegistry.getById(_themeId);

    return MaterialApp(
      title: 'Theme Demo',
      debugShowCheckedModeBanner: false,

      theme: ThemeFactory.build(selectedTheme.light),
      darkTheme: ThemeFactory.build(selectedTheme.dark),
      themeMode: _themeMode,

      home: HomeScreen(
        themes: ThemeRegistry.themes,
        selectedThemeId: selectedTheme.id,
        themeMode: _themeMode,
        onThemeChanged: _changeTheme,
        onThemeModeChanged: _changeThemeMode,
      ),
    );
  }
}