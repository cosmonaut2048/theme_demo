import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:theme_demo/main.dart';

void main() {
  testWidgets(
    'Application changes color theme and display mode',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ThemeDemoApp());
      await tester.pumpAndSettle();

      MaterialApp getApp() {
        return tester.widget<MaterialApp>(
          find.byType(MaterialApp),
        );
      }

      // Начальный режим.
      expect(getApp().themeMode, ThemeMode.system);

      // Выбор светлого режима.
      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();

      expect(getApp().themeMode, ThemeMode.light);

      // Выбор Gruvbox.
      await tester.tap(
        find.byType(DropdownButton<String>),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Gruvbox').last);
      await tester.pumpAndSettle();

      expect(
        getApp().theme!.colorScheme.primary,
        const Color(0xFF076678),
      );

      // При изменении палитры режим сохраняется.
      expect(getApp().themeMode, ThemeMode.light);

      // Переключение в тёмный режим.
      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(getApp().themeMode, ThemeMode.dark);

      // Цветовая тема сохраняется.
      expect(
        getApp().darkTheme!.colorScheme.primary,
        const Color(0xFF83A598),
      );

      // Проверка фактически применённой темы.
      final context = tester.element(
        find.text('Демонстрация стилей'),
      );

      expect(
        Theme.of(context).brightness,
        Brightness.dark,
      );

      expect(
        Theme.of(context).colorScheme.primary,
        const Color(0xFF83A598),
      );
    },
  );
}