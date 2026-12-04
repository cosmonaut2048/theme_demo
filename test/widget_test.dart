import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:theme_demo/main.dart';
import 'package:theme_demo/theme/theme_registry.dart';

void main() {
  // Получение фактически применённой темы.
  ThemeData getTheme(WidgetTester tester) {
    final context = tester.element(
      find.text('Демонстрация стилей'),
    );

    return Theme.of(context);
  }

  // Получение корневого MaterialApp.
  MaterialApp getApp(WidgetTester tester) {
    return tester.widget<MaterialApp>(
      find.byType(MaterialApp),
    );
  }

  // Инициализация приложения перед каждым тестом.
  Future<void> startApp(WidgetTester tester) async {
    tester.binding.platformDispatcher
        .platformBrightnessTestValue = Brightness.light;

    addTearDown(
      tester.binding.platformDispatcher
          .clearPlatformBrightnessTestValue,
    );

    await tester.pumpWidget(const ThemeDemoApp());
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Application displays main screen',
        (tester) async {
      await startApp(tester);

      expect(find.text('Theme Demo'), findsOneWidget);
      expect(find.text('Демонстрация стилей'), findsOneWidget);
      expect(find.text('Цветовая тема'), findsOneWidget);

      expect(
        find.byType(DropdownMenu<String>),
        findsOneWidget,
      );

      expect(find.byType(Card), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.byType(OutlinedButton), findsOneWidget);
    },
  );

  testWidgets(
    'Application switches between light and dark modes',
        (tester) async {
      await startApp(tester);

      final toggleButton = find.byTooltip(
        'Переключить режим',
      );

      // Начальная светлая тема.
      expect(getTheme(tester).brightness, Brightness.light);
      expect(find.byIcon(Icons.dark_mode), findsOneWidget);

      // Переключение в тёмный режим.
      await tester.tap(toggleButton);
      await tester.pumpAndSettle();

      expect(getApp(tester).themeMode, ThemeMode.dark);
      expect(getTheme(tester).brightness, Brightness.dark);
      expect(find.byIcon(Icons.light_mode), findsOneWidget);

      // Возвращение в светлый режим.
      await tester.tap(toggleButton);
      await tester.pumpAndSettle();

      expect(getApp(tester).themeMode, ThemeMode.light);
      expect(getTheme(tester).brightness, Brightness.light);
      expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    },
  );

  testWidgets(
    'Dropdown contains all registered themes',
        (tester) async {
      await startApp(tester);

      final dropdown = tester.widget<DropdownMenu<String>>(
        find.byType(DropdownMenu<String>),
      );

      expect(
        dropdown.dropdownMenuEntries.map((entry) => entry.value),
        orderedEquals(
          ThemeRegistry.themes.map((theme) => theme.id),
        ),
      );

      expect(
        dropdown.dropdownMenuEntries.map((entry) => entry.label),
        orderedEquals(
          ThemeRegistry.themes.map((theme) => theme.name),
        ),
      );
    },
  );

  testWidgets(
    'Application changes color theme and preserves display mode',
        (tester) async {
      await startApp(tester);

      final gruvbox = ThemeRegistry.getById('gruvbox');

      // Открытие выпадающего списка.
      await tester.tap(find.byType(DropdownMenu<String>));
      await tester.pumpAndSettle();

      // Выбор Gruvbox.
      await tester.tap(find.text(gruvbox.name).last);
      await tester.pumpAndSettle();

      // Проверка светлой цветовой схемы.
      expect(
        getTheme(tester).colorScheme,
        gruvbox.light,
      );

      // Системный режим не должен измениться.
      expect(getApp(tester).themeMode, ThemeMode.system);

      // Переключение в тёмный режим.
      await tester.tap(
        find.byTooltip('Переключить режим'),
      );
      await tester.pumpAndSettle();

      // Проверка сохранения палитры.
      expect(getApp(tester).themeMode, ThemeMode.dark);

      expect(
        getTheme(tester).colorScheme,
        gruvbox.dark,
      );

      // Выбор другой палитры в тёмном режиме.
      final ocean = ThemeRegistry.getById('ocean');

      await tester.tap(find.byType(DropdownMenu<String>));
      await tester.pumpAndSettle();

      await tester.tap(find.text(ocean.name).last);
      await tester.pumpAndSettle();

      expect(getApp(tester).themeMode, ThemeMode.dark);

      expect(
        getTheme(tester).colorScheme,
        ocean.dark,
      );
    },
  );

  testWidgets(
    'ElevatedButton displays SnackBar',
        (tester) async {
      await startApp(tester);

      final button = find.byType(ElevatedButton);

      await tester.ensureVisible(button);
      await tester.pumpAndSettle();

      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);

      expect(
        find.text('Основная кнопка нажата'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'OutlinedButton displays SnackBar',
        (tester) async {
      await startApp(tester);

      final button = find.byType(OutlinedButton);

      await tester.ensureVisible(button);
      await tester.pumpAndSettle();

      await tester.tap(button);
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);

      expect(
        find.text('Контурная кнопка нажата'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Local text style overrides global theme',
        (tester) async {
      await startApp(tester);

      final finder = find.text('Локальный стиль');

      await tester.scrollUntilVisible(
        finder,
        100,
        scrollable: find.byType(Scrollable).first,
      );

      final text = tester.widget<Text>(finder);

      expect(text.style?.color, Colors.pink);
      expect(text.style?.fontWeight, FontWeight.bold);
      expect(text.textAlign, TextAlign.center);
    },
  );

  testWidgets(
    'Content width is limited and centered on wide screens',
        (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(1440, 900),
      );

      addTearDown(
            () => tester.binding.setSurfaceSize(null),
      );

      await startApp(tester);

      final listView = find.byType(ListView);
      final rect = tester.getRect(listView);

      expect(rect.width, 600);
      expect(rect.center.dx, closeTo(720, 0.01));
    },
  );

  testWidgets(
    'Content adapts to narrow screens',
        (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(400, 800),
      );

      addTearDown(
            () => tester.binding.setSurfaceSize(null),
      );

      await startApp(tester);

      final listView = find.byType(ListView);
      final rect = tester.getRect(listView);

      expect(rect.width, 400);
      expect(rect.center.dx, closeTo(200, 0.01));

      expect(tester.takeException(), isNull);
    },
  );
}