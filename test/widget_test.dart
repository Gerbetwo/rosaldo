import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rodasaldo/app.dart';
import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/core/database/database_provider.dart';
import 'package:rodasaldo/features/settings/presentation/settings_screen.dart';

void main() {
  testWidgets('RodaSaldo navigation shell renders and switches all tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWith((Ref ref) {
            final db = AppDatabase(NativeDatabase.memory());
            ref.onDispose(db.close);
            return db;
          }),
        ],
        child: const RodaSaldoApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('RodaSaldo'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Start Shift'), findsOneWidget);

    await tester.tap(find.text('Shifts'));
    await tester.pumpAndSettle();
    expect(find.text('No work shifts logged yet'), findsOneWidget);

    await tester.tap(find.text('Expenses'));
    await tester.pumpAndSettle();
    expect(find.text('No expenses logged yet'), findsOneWidget);

    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Excel (.xlsx) export and WhatsApp/Email sharing ready for Sprint 2.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Vehicle Profile'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Save Settings'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(SettingsScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Save Settings'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
