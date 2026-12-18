import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:strallo/main.dart' as app;

void main() {
  for (final scale in [1.0, 1.5, 2.0]) {
    testWidgets('navega entre as quatro abas com escala $scale', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      app.main();
      await tester.pumpAndSettle();

      const labels = ['Hoje', 'Acadêmico', 'Foco', 'Mais'];
      final navigationBar = find.byType(NavigationBar);
      final tabScaffold = find.byType(Scaffold).last;
      Finder tabTitle(String label) =>
          find.descendant(of: tabScaffold, matching: find.text(label));

      expect(navigationBar, findsOneWidget);
      expect(tabTitle('Hoje'), findsOneWidget);
      expect(tester.widget<NavigationBar>(navigationBar).selectedIndex, 0);
      expect(find.byType(FloatingActionButton), findsNothing);

      for (final label in labels) {
        final destination = find.widgetWithText(NavigationDestination, label);
        expect(destination, findsOneWidget);
        final size = tester.getSize(destination);
        expect(size.width, greaterThanOrEqualTo(48));
        expect(size.height, greaterThanOrEqualTo(48));
      }

      for (final (index, label) in labels.indexed.skip(1)) {
        await tester.tap(find.widgetWithText(NavigationDestination, label));
        await tester.pumpAndSettle();
        expect(
          tester.widget<NavigationBar>(navigationBar).selectedIndex,
          index,
        );
        expect(tabTitle(label), findsOneWidget);
        expect(tabTitle(labels[index - 1]), findsNothing);
      }

      expect(tester.takeException(), isNull);
    });
  }
}
