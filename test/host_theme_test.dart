// The legacy libraries are used to check the apps that have not migrated yet.
// ignore: deprecated_member_use
import 'package:flutter/cupertino.dart' as legacy_cupertino;
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:alert_info/alert_info.dart';
import 'package:alert_info/src/utils/host_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const inversePrimary = Color(0xFF123456);

void main() {
  Future<HostTheme> read(
    WidgetTester tester,
    Widget Function(Widget home) app,
  ) async {
    late HostTheme theme;
    await tester.pumpWidget(
      app(
        Builder(
          builder: (context) {
            theme = HostTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );
    return theme;
  }

  testWidgets('reads the theme of a material_ui app', (tester) async {
    final theme = await read(
      tester,
      (home) => MaterialApp(
        theme: ThemeData(
          colorScheme: const ColorScheme.dark(inversePrimary: inversePrimary),
          fontFamily: 'Custom',
        ),
        home: home,
      ),
    );
    expect(theme.brightness, Brightness.dark);
    expect(theme.inversePrimary, inversePrimary);
    expect(theme.textStyle?.fontFamily, 'Custom');
  });

  testWidgets('reads the theme of a flutter/material.dart app', (tester) async {
    final theme = await read(
      tester,
      (home) => legacy.MaterialApp(
        theme: legacy.ThemeData(
          colorScheme: const legacy.ColorScheme.dark(
            inversePrimary: inversePrimary,
          ),
          fontFamily: 'Custom',
        ),
        home: home,
      ),
    );
    expect(theme.brightness, Brightness.dark);
    expect(theme.inversePrimary, inversePrimary);
    expect(theme.textStyle?.fontFamily, 'Custom');
  });

  testWidgets('reads the theme of a flutter/cupertino.dart app', (
    tester,
  ) async {
    final theme = await read(
      tester,
      (home) => legacy_cupertino.CupertinoApp(
        theme: const legacy_cupertino.CupertinoThemeData(
          brightness: Brightness.dark,
        ),
        home: home,
      ),
    );
    expect(theme.brightness, Brightness.dark);
    expect(theme.inverseSurface.computeLuminance(), greaterThan(0.5));
    expect(theme.onInverseSurface.computeLuminance(), lessThan(0.2));
  });

  testWidgets('uses the closest theme when both are present', (tester) async {
    final theme = await read(
      tester,
      (home) => legacy.MaterialApp(
        theme: legacy.ThemeData.dark(),
        home: Theme(
          data: ThemeData(colorScheme: const ColorScheme.light()),
          child: home,
        ),
      ),
    );
    expect(theme.brightness, Brightness.light);
  });

  testWidgets('displays a light alert in a dark flutter/material.dart app', (
    tester,
  ) async {
    late BuildContext context;
    await tester.pumpWidget(
      legacy.MaterialApp(
        theme: legacy.ThemeData.dark(),
        home: Builder(
          builder: (value) {
            context = value;
            return const SizedBox();
          },
        ),
      ),
    );
    AlertInfo.show(context: context, text: 'message', action: 'Undo');
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final container = tester.widget<Container>(
      find.descendant(
        of: find.byType(Dismissible),
        matching: find.byType(Container),
      ),
    );
    final color = (container.decoration! as BoxDecoration).color!;
    expect(color.computeLuminance(), greaterThan(0.5));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('message'), findsNothing);
  });
}
