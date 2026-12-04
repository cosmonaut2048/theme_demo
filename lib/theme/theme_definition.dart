import 'package:flutter/material.dart';

class ThemeDefinition {
  final String id;
  final String name;

  final ColorScheme light;
  final ColorScheme dark;

  const ThemeDefinition({
    required this.id,
    required this.name,
    required this.light,
    required this.dark,
  });

  factory ThemeDefinition.fromSeed({
    required String id,
    required String name,
    required Color seedColor,
  }) {
    return ThemeDefinition(
      id: id,
      name: name,
      light: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.light,
      ),
      dark: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: Brightness.dark,
      ),
    );
  }
}