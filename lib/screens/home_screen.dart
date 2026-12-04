import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Demo'),
        backgroundColor: theme.primaryColorDark,
        actions: [
          IconButton(
            tooltip: 'Переключить тему',
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            // Использование глобального TextTheme.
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

            // Карточка наследует глобальный CardTheme.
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

            // Кнопка наследует ElevatedButtonTheme.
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

            // Кнопка наследует OutlinedButtonTheme.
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

            // Локальное переопределение глобального стиля.
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Локальный стиль',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDarkMode
                            ? Colors.pink.shade400
                            : Colors.pink.shade900,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Графический дизайн это моя страсть',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDarkMode
                            ? Colors.pink.shade400
                            : Colors.pink.shade900,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}