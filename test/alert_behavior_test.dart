import 'package:alert_info/alert_info.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

/// Pumps an app and returns a context located below its navigator.
Future<BuildContext> pumpHost(WidgetTester tester, {ThemeData? theme}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: const Scaffold(body: SizedBox.expand()),
    ),
  );
  return tester.element(find.byType(SizedBox).first);
}

/// Runs the measuring frame and the opening animation.
Future<void> pumpOpening(WidgetTester tester) async {
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  testWidgets('is removed from the tree once the duration has elapsed', (
    tester,
  ) async {
    final context = await pumpHost(tester);
    AlertInfo.show(context: context, text: 'message', duration: 1);
    await pumpOpening(tester);
    expect(find.text('message'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('message'), findsNothing);
  });

  testWidgets('leaves no pending timer when the app is disposed', (
    tester,
  ) async {
    final context = await pumpHost(tester);
    AlertInfo.show(context: context, text: 'message', duration: 60);
    await pumpOpening(tester);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('only keeps the last alert shown in the same frame', (
    tester,
  ) async {
    final context = await pumpHost(tester);
    AlertInfo.show(context: context, text: 'first', duration: 1);
    AlertInfo.show(context: context, text: 'second', duration: 1);
    await pumpOpening(tester);
    expect(find.text('first'), findsNothing);
    expect(find.text('second'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  testWidgets('a long message stays inside a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(360, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final context = await pumpHost(tester);
    AlertInfo.show(
      context: context,
      text: 'A long message to display ' * 5,
      duration: 1,
      action: 'Undo',
    );
    await pumpOpening(tester);
    final rect = tester.getRect(find.byType(Dismissible));
    expect(rect.left, greaterThanOrEqualTo(0));
    expect(rect.right, lessThanOrEqualTo(360));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  testWidgets('applies actionColor and calls actionCallback', (tester) async {
    var calls = 0;
    final context = await pumpHost(tester);
    AlertInfo.show(
      context: context,
      text: 'message',
      duration: 1,
      action: 'Undo',
      actionColor: const Color(0xFF123456),
      actionCallback: () => calls++,
    );
    await pumpOpening(tester);
    final label = tester.widget<RichText>(
      find.descendant(of: find.text('Undo'), matching: find.byType(RichText)),
    );
    expect(label.text.style?.color, const Color(0xFF123456));

    await tester.tap(find.text('Undo'));
    expect(calls, 1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  testWidgets('can be swiped away', (tester) async {
    final context = await pumpHost(tester);
    AlertInfo.show(context: context, text: 'message', duration: 30);
    await pumpOpening(tester);
    await tester.fling(find.text('message'), const Offset(300, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('message'), findsNothing);
  });

  testWidgets('uses the overlay of the given context', (tester) async {
    final keys = [GlobalKey(), GlobalKey()];
    await tester.pumpWidget(
      MaterialApp(
        home: Column(
          children: [
            for (final key in keys)
              Expanded(
                child: Navigator(
                  key: key,
                  onGenerateRoute: (_) => MaterialPageRoute<void>(
                    builder: (_) => const SizedBox.expand(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    for (final key in keys) {
      final context = tester.element(
        find.descendant(
          of: find.byKey(key),
          matching: find.byWidgetPredicate(
            (w) => w is SizedBox && w.width == double.infinity,
          ),
        ),
      );
      AlertInfo.show(context: context, text: 'message', duration: 1);
      await pumpOpening(tester);
      expect(
        find.descendant(of: find.byKey(key), matching: find.text('message')),
        findsOneWidget,
      );
    }
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });

  testWidgets('can be displayed at the bottom', (tester) async {
    final context = await pumpHost(tester);
    AlertInfo.show(
      context: context,
      text: 'message',
      duration: 1,
      padding: 50,
      position: MessagePosition.bottom,
    );
    await pumpOpening(tester);
    expect(tester.getRect(find.byType(Dismissible)).bottom, 600 - 50);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
  });
}
