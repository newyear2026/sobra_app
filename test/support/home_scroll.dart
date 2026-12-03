import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sobra_app/screens/home_screen.dart';

/// Scrolls Inicio until [finder] is on screen.
///
/// The cycle's headline, its two tiles and the lines under them sit above
/// the room now, so on a test-sized view much of Inicio starts below the
/// fold — and its lazy list has not built those rows yet.
Future<void> scrollHomeTo(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      150,
      scrollable: find
          .descendant(
            of: find.byType(HomeScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
  }
  await tester.ensureVisible(finder);
  await tester.pump();
}
