import 'package:flutter/material.dart';

import '../theme/theme_definition.dart';

class HomeScreen extends StatelessWidget {
  final List<ThemeDefinition> themes;
  final String selectedThemeId;
  final ThemeMode themeMode;

  final ValueChanged<String> onThemeChanged;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const HomeScreen({
    super.key,
    required this.themes,
    required this.selectedThemeId,
    required this.themeMode,
    required this.onThemeChanged,
    required this.onThemeModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDarkMode =
        theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primaryContainer,
        title: const Text('Theme Demo'),
        actions: [
          IconButton(
            tooltip: 'Переключить режим',
            onPressed: () {
              onThemeModeChanged(
                isDarkMode
                    ? ThemeMode.light
                    : ThemeMode.dark,
              );
            },
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                // Выбор цветовой темы.
                DropdownMenu<String>(
                  initialSelection: selectedThemeId,
                  label: const Text('Цветовая тема'),

                  expandedInsets: EdgeInsets.zero,

                  requestFocusOnTap: false,
                  enableFilter: false,
                  enableSearch: false,

                  dropdownMenuEntries: themes.map((item) {
                    return DropdownMenuEntry<String>(
                      value: item.id,
                      label: item.name,
                    );
                  }).toList(),

                  onSelected: (value) {
                    if (value != null) {
                      onThemeChanged(value);
                    }
                  },
                ),

                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),

                // Глобальный текстовый стиль.
                Text(
                  'Демонстрация стилей',
                  style: theme.textTheme.headlineMedium,
                ),

                const SizedBox(height: 8),

                Text(
                  'Текст из глобальной темы',
                  style: theme.textTheme.bodyMedium,
                ),

                const SizedBox(height: 24),

                // Глобальный стиль карточки.
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Карточка',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Стиль задан в CardTheme',
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Глобальный стиль основной кнопки.
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text('Основная кнопка нажата'),
                      ),
                    );
                  },
                  child: const Text('Основная кнопка'),
                ),

                const SizedBox(height: 12),

                // Глобальный стиль контурной кнопки.
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text('Контурная кнопка нажата'),
                      ),
                    );
                  },
                  child: const Text('Контурная кнопка'),
                ),

                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),

                // Локальное переопределение стиля.
                Text(
                  'Локальный стиль',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.pink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            ),
          ),
        ),
    );
  }
}