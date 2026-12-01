import 'package:flutter_test/flutter_test.dart';

import 'package:week13_static_screen/main.dart';

void main() {
  testWidgets('Home screen shows key wireframe content',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('HOME'), findsNWidgets(2)); // app bar + bottom nav
    expect(find.text('IMAGE / BANNER'), findsOneWidget);
    expect(find.text('TITLE / HEADING'), findsOneWidget);
    expect(find.text('CONTENT ITEM'), findsNWidgets(2));
    expect(find.text('SEARCH'), findsOneWidget);
    expect(find.text('PROFILE'), findsOneWidget);
  });
}
