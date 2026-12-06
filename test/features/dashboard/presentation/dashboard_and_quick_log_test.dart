import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rodasaldo/app.dart';
import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/core/database/database_provider.dart';
import 'package:rodasaldo/features/dashboard/presentation/dashboard_screen.dart';
import 'package:rodasaldo/features/expenses/data/drift_expenses_repository.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';

void main() {
  Future<AppDatabase> createTestDatabase(
    WidgetTester tester, {
    Future<void> Function(AppDatabase db)? seed,
  }) async {
    final db = AppDatabase(NativeDatabase.memory());
    if (seed != null) {
      await tester.runAsync(() => seed(db));
    }
    return db;
  }

  Widget wrapWithDatabase(AppDatabase db) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWith((Ref ref) {
          ref.onDispose(db.close);
          return db;
        }),
      ],
      child: const RodaSaldoApp(),
    );
  }

  Future<void> disposeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  }

  testWidgets('Dashboard renders seeded KPIs and switches period filters', (
    WidgetTester tester,
  ) async {
    final now = DateTime.now();
    final db = await createTestDatabase(
      tester,
      seed: (AppDatabase db) async {
        final shiftsRepo = DriftShiftsRepository(db);
        final expensesRepo = DriftExpensesRepository(db);

        // Today's closed shift (+150,000, 100 km) & fuel (-50,000, 2.5 gal)
        await shiftsRepo.logCompletedShift(
          vehicleId: AppDatabase.defaultVehicleId,
          startedAt: now.subtract(const Duration(hours: 5)),
          endedAt: now.subtract(const Duration(hours: 1)),
          startOdometerKm: 10000,
          endOdometerKm: 10100,
          grossEarningsMinor: 150000,
        );
        await expensesRepo.addFuelExpense(
          vehicleId: AppDatabase.defaultVehicleId,
          amountMinor: 50000,
          fuelQuantityMilliUnits: 2500,
          occurredAt: now.subtract(const Duration(hours: 2)),
          odometerKm: 10050,
        );

        // Older shift last month (+100,000, 80 km) visible only under All
        final older = now.subtract(const Duration(days: 40));
        await shiftsRepo.logCompletedShift(
          vehicleId: AppDatabase.defaultVehicleId,
          startedAt: older,
          endedAt: older.add(const Duration(hours: 4)),
          startOdometerKm: 9800,
          endOdometerKm: 9880,
          grossEarningsMinor: 100000,
        );
      },
    );

    await tester.pumpWidget(wrapWithDatabase(db));
    await tester.pumpAndSettle();

    // Today net profit: 150,000 - 50,000 = 100,000; Distance: 100 km; Efficiency: 40.0 km/gal.
    expect(
      tester
          .widget<Text>(find.byKey(const Key('dashboard_net_profit_value')))
          .data,
      r'$100.000',
    );
    final dashboardScroll = find
        .descendant(
          of: find.byType(DashboardScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.text('100 km'),
      200,
      scrollable: dashboardScroll,
    );
    expect(find.text('100 km'), findsOneWidget);
    expect(find.text('40.0 km/gal'), findsOneWidget);

    // Scroll back up and switch period to All -> Net Profit becomes 200,000 and Distance becomes 180 km.
    await tester.scrollUntilVisible(
      find.text('All'),
      -200,
      scrollable: dashboardScroll,
    );
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<Text>(find.byKey(const Key('dashboard_net_profit_value')))
          .data,
      r'$200.000',
    );
    await tester.scrollUntilVisible(
      find.text('180 km'),
      200,
      scrollable: dashboardScroll,
    );
    expect(find.text('180 km'), findsOneWidget);
    await disposeApp(tester);
  });

  testWidgets(
    'Quick Fuel sheet auto-calculates quantity, validates, and updates Dashboard',
    (WidgetTester tester) async {
      final db = await createTestDatabase(tester);
      await tester.pumpWidget(wrapWithDatabase(db));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('dashboard_quick_fuel_button')));
      await tester.pumpAndSettle();
      expect(find.text('Quick Fuel Refill'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('fuel_submit_button')));
      await tester.tap(find.byKey(const Key('fuel_submit_button')));
      await tester.pumpAndSettle();
      expect(find.text('Enter a fuel cost greater than 0'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('fuel_total_cost_field')),
        '60000',
      );
      await tester.enterText(
        find.byKey(const Key('fuel_unit_price_field')),
        '15000',
      );
      await tester.pump();

      final quantityField = tester.widget<TextFormField>(
        find.byKey(const Key('fuel_quantity_field')),
      );
      expect(quantityField.controller?.text, '4');

      await tester.ensureVisible(find.byKey(const Key('fuel_submit_button')));
      await tester.tap(find.byKey(const Key('fuel_submit_button')));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Text>(find.byKey(const Key('dashboard_net_profit_value')))
            .data,
        r'-$60.000',
      );
      expect(find.text(r'$60.000'), findsWidgets);
      await disposeApp(tester);
    },
  );

  testWidgets(
    'Quick Expense sheet validates and persists categorized operating expense',
    (WidgetTester tester) async {
      final db = await createTestDatabase(tester);
      await tester.pumpWidget(wrapWithDatabase(db));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('dashboard_quick_expense_button')));
      await tester.pumpAndSettle();
      expect(find.text('Quick Expense'), findsOneWidget);

      await tester.tap(find.text('Car Wash'));
      await tester.enterText(
        find.byKey(const Key('expense_amount_field')),
        '25000',
      );
      await tester.ensureVisible(
        find.byKey(const Key('expense_submit_button')),
      );
      await tester.tap(find.byKey(const Key('expense_submit_button')));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Text>(find.byKey(const Key('dashboard_net_profit_value')))
            .data,
        r'-$25.000',
      );
      await disposeApp(tester);
    },
  );

  testWidgets(
    'Start and End Shift quick-log validates odometer and updates Dashboard KPIs',
    (WidgetTester tester) async {
      final db = await createTestDatabase(tester);
      await tester.pumpWidget(wrapWithDatabase(db));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('dashboard_start_shift_button')));
      await tester.pumpAndSettle();
      expect(find.text('Start Work Shift'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('shift_start_odo_field')),
        '45000',
      );
      await tester.ensureVisible(find.byKey(const Key('shift_submit_button')));
      await tester.tap(find.byKey(const Key('shift_submit_button')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('dashboard_end_shift_button')),
        findsOneWidget,
      );

      await tester.tap(find.byKey(const Key('dashboard_end_shift_button')));
      await tester.pumpAndSettle();
      expect(find.text('End Work Shift'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('shift_end_odo_field')),
        '44900',
      );
      await tester.enterText(
        find.byKey(const Key('shift_gross_field')),
        '200000',
      );
      await tester.ensureVisible(find.byKey(const Key('shift_submit_button')));
      await tester.tap(find.byKey(const Key('shift_submit_button')));
      await tester.pumpAndSettle();

      expect(find.text('Must be >= start odometer (45000 km)'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('shift_end_odo_field')),
        '45120',
      );
      await tester.ensureVisible(find.byKey(const Key('shift_submit_button')));
      await tester.tap(find.byKey(const Key('shift_submit_button')));
      await tester.pumpAndSettle();

      expect(
        tester
            .widget<Text>(find.byKey(const Key('dashboard_net_profit_value')))
            .data,
        r'$200.000',
      );
      await tester.scrollUntilVisible(
        find.text('120 km'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(DashboardScreen),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('120 km'), findsOneWidget);
      await disposeApp(tester);
    },
  );
}
