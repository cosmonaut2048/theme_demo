import 'package:flutter/material.dart';

import '../theme_definition.dart';

class GruvboxPalette {
  static const ThemeDefinition theme = ThemeDefinition(
    id: 'gruvbox',
    name: 'Gruvbox',

    light: ColorScheme.light(
      primary: Color(0xFF076678),
      onPrimary: Color(0xFFFBF1C7),
      primaryContainer: Color(0xFFD5C4A1),
      onPrimaryContainer: Color(0xFF282828),

      secondary: Color(0xFF79740E),
      onSecondary: Color(0xFFFBF1C7),
      secondaryContainer: Color(0xFFEBDBB2),
      onSecondaryContainer: Color(0xFF3C3836),

      tertiary: Color(0xFF8F3F71),
      onTertiary: Color(0xFFFBF1C7),

      surface: Color(0xFFFBF1C7),
      onSurface: Color(0xFF3C3836),
      onSurfaceVariant: Color(0xFF504945),

      surfaceContainerLow: Color(0xFFF2E5BC),
      surfaceContainer: Color(0xFFEBDBB2),
      surfaceContainerHigh: Color(0xFFD5C4A1),
      surfaceContainerHighest: Color(0xFFBDAE93),

      error: Color(0xFF9D0006),
      onError: Color(0xFFFBF1C7),

      outline: Color(0xFF928374),
    ),

    dark: ColorScheme.dark(
      primary: Color(0xFF83A598),
      onPrimary: Color(0xFF282828),
      primaryContainer: Color(0xFF3C3836),
      onPrimaryContainer: Color(0xFFEBDBB2),

      secondary: Color(0xFFB8BB26),
      onSecondary: Color(0xFF282828),
      secondaryContainer: Color(0xFF504945),
      onSecondaryContainer: Color(0xFFEBDBB2),

      tertiary: Color(0xFFD3869B),
      onTertiary: Color(0xFF282828),

      surface: Color(0xFF282828),
      onSurface: Color(0xFFEBDBB2),
      onSurfaceVariant: Color(0xFFD5C4A1),

      surfaceContainerLow: Color(0xFF32302F),
      surfaceContainer: Color(0xFF3C3836),
      surfaceContainerHigh: Color(0xFF45403D),
      surfaceContainerHighest: Color(0xFF504945),

      error: Color(0xFFFB4934),
      onError: Color(0xFF282828),

      outline: Color(0xFF928374),
    ),
  );
}