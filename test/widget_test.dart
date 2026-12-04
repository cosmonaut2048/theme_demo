import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:theme_demo/main.dart';

void main() {
  testWidgets(
    'Application switches between light and dark themes',
        (WidgetTester tester) async {
      await tester.pumpWidget(const ThemeDemoApp());

      MaterialApp app = tester.widget<MaterialApp>(
        find.byType(MaterialApp),
      );

      expect(app.themeMode, ThemeMode.light);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      app = tester.widget<MaterialApp>(
        find.byType(MaterialApp),
      );

      expect(app.themeMode, ThemeMode.dark);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      app = tester.widget<MaterialApp>(
        find.byType(MaterialApp),
      );

      expect(app.themeMode, ThemeMode.light);
    },
  );
}