import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rodasaldo/app.dart';

void main() {
  testWidgets('RodaSaldo navigation shell renders and switches tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: RodaSaldoApp()));
    await tester.pumpAndSettle();

    expect(find.text('RodaSaldo'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text('Shifts'));
    await tester.pumpAndSettle();
    expect(
      find.text('Shift start/end and earnings logging ready for Sprint 2.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Expenses'));
    await tester.pumpAndSettle();
    expect(
      find.text('Fuel and expense logging ready for Sprint 2.'),
      findsOneWidget,
    );
  });
}
