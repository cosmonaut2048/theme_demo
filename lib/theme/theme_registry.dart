import 'package:flutter/material.dart';

import 'theme_definition.dart';
import 'palettes/gruvbox_palette.dart';

class ThemeRegistry {
  static final List<ThemeDefinition> themes =
  List.unmodifiable([
    ThemeDefinition.fromSeed(
      id: 'default',
      name: 'Default',
      seedColor: const Color(0xFF42A5F5),
    ),

    ThemeDefinition.fromSeed(
      id: 'forest',
      name: 'Forest',
      seedColor: const Color(0xFF2E7D32),
    ),

    GruvboxPalette.theme,
  ]);

  static ThemeDefinition get defaultTheme => themes.first;

  static ThemeDefinition getById(String id) {
    return themes.firstWhere(
          (theme) => theme.id == id,
      orElse: () => defaultTheme,
    );
  }
}