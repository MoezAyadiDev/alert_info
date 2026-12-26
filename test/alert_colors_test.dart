// The legacy library is used to check the apps that have not migrated yet.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:alert_info/alert_info.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

typedef AlertColors = ({Color? background, Color? text, Color? action});

const AlertColors lightColors = (
  background: Color(0xFF102030),
  text: Color(0xFFE0F0FF),
  action: Color(0xFFFFCC00),
);
const AlertColors darkColors = (
  background: Color(0xFFF0E0D0),
  text: Color(0xFF301000),
  action: Color(0xFF0044AA),
);

Widget modernApp(Brightness brightness, AlertColors colors, Widget home) {
  return MaterialApp(
    theme: ThemeData(
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: const Color(0xFFFF0000),
            brightness: brightness,
          ).copyWith(
            inverseSurface: colors.background,
            onInverseSurface: colors.text,
            inversePrimary: colors.action,
          ),
    ),
    home: home,
  );
}

Widget legacyApp(Brightness brightness, AlertColors colors, Widget home) {
  return legacy.MaterialApp(
    theme: legacy.ThemeData(
      colorScheme:
          legacy.ColorScheme.fromSeed(
            seedColor: const Color(0xFFFF0000),
            brightness: brightness,
          ).copyWith(
            inverseSurface: colors.background,
            onInverseSurface: colors.text,
            inversePrimary: colors.action,
          ),
    ),
    home: home,
  );
}

/// Displays an alert in [app] and returns the colors that are painted.
Future<AlertColors> displayedColors(
  WidgetTester tester,
  Widget Function(Widget home) app, {
  AlertColors overrides = (background: null, text: null, action: null),
}) async {
  late BuildContext context;
  await tester.pumpWidget(
    app(
      Builder(
        builder: (value) {
          context = value;
          return const SizedBox();
        },
      ),
    ),
  );
  AlertInfo.show(
    context: context,
    text: 'message',
    action: 'Undo',
    duration: 1,
    backgroundColor: overrides.background,
    textColor: overrides.text,
    actionColor: overrides.action,
  );
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));

  Color? textColor(String text) => tester
      .widget<RichText>(
        find.descendant(of: find.text(text), matching: find.byType(RichText)),
      )
      .text
      .style
      ?.color;
  final container = tester.widget<Container>(
    find.descendant(
      of: find.byType(Dismissible),
      matching: find.byType(Container),
    ),
  );
  final colors = (
    background: (container.decoration! as BoxDecoration).color,
    text: textColor('message'),
    action: textColor('Undo'),
  );
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
  return colors;
}

void main() {
  for (final (appName, app) in [
    ('material_ui', modernApp),
    ('flutter/material.dart', legacyApp),
  ]) {
    for (final (brightness, colors) in [
      (Brightness.light, lightColors),
      (Brightness.dark, darkColors),
    ]) {
      testWidgets('uses the ${brightness.name} theme of a $appName app', (
        tester,
      ) async {
        final displayed = await displayedColors(
          tester,
          (home) => app(brightness, colors, home),
        );
        expect(displayed, colors);
      });

      testWidgets(
        'color params override the ${brightness.name} theme of a $appName app',
        (tester) async {
          const AlertColors overrides = (
            background: Color(0xFF111111),
            text: Color(0xFF222222),
            action: Color(0xFF333333),
          );
          final displayed = await displayedColors(
            tester,
            (home) => app(brightness, colors, home),
            overrides: overrides,
          );
          expect(displayed, overrides);
        },
      );
    }
  }
}
