import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rodasaldo/app.dart';
import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/core/database/database_provider.dart';
import 'package:rodasaldo/features/expenses/data/drift_expenses_repository.dart';
import 'package:rodasaldo/features/export/domain/export_report_data.dart';
import 'package:rodasaldo/features/export/domain/export_storage_service.dart';
import 'package:rodasaldo/features/export/domain/saved_export_file.dart';
import 'package:rodasaldo/features/export/domain/share_service.dart';
import 'package:rodasaldo/features/export/presentation/export_screen.dart';
import 'package:rodasaldo/features/export/presentation/providers/export_providers.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';

class _FakeStorageService implements ExportStorageService {
  final List<SavedExportFile> files = <SavedExportFile>[];
  Uint8List? lastSavedBytes;

  @override
  Future<SavedExportFile> saveWorkbook({
    required Uint8List bytes,
    required ExportReportData reportData,
  }) async {
    lastSavedBytes = bytes;
    final file = SavedExportFile(
      path: '/tmp/RodaSaldo_test.xlsx',
      fileName: 'RodaSaldo_test.xlsx',
      sizeBytes: bytes.length,
      modifiedAt: DateTime(2026, 12, 5, 18, 0),
    );
    files
      ..removeWhere((SavedExportFile f) => f.path == file.path)
      ..insert(0, file);
    return file;
  }

  @override
  Future<List<SavedExportFile>> listSavedReports() async =>
      List<SavedExportFile>.from(files);

  @override
  Future<void> deleteReport(String filePath) async {
    files.removeWhere((SavedExportFile f) => f.path == filePath);
  }
}

class _FakeShareService implements ShareService {
  String? lastSharedFilePath;
  String? lastSharedSubject;
  String? lastSharedText;
  int shareWorkbookCalls = 0;
  int shareTextCalls = 0;

  @override
  Future<ShareExecutionResult> shareWorkbook({
    required String filePath,
    required String subject,
    required String text,
  }) async {
    shareWorkbookCalls += 1;
    lastSharedFilePath = filePath;
    lastSharedSubject = subject;
    lastSharedText = text;
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }

  @override
  Future<ShareExecutionResult> shareBackupFile({
    required String filePath,
    required String subject,
    required String text,
  }) async {
    lastSharedFilePath = filePath;
    lastSharedSubject = subject;
    lastSharedText = text;
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }

  @override
  Future<ShareExecutionResult> shareText({
    required String subject,
    required String text,
  }) async {
    shareTextCalls += 1;
    lastSharedSubject = subject;
    lastSharedText = text;
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }
}

void main() {
  Future<void> disposeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  }

  testWidgets(
    'ExportScreen updates preview by preset, disables empty export, and exports & shares xlsx',
    (WidgetTester tester) async {
      final now = DateTime.now();
      final db = AppDatabase(NativeDatabase.memory());
      final fakeStorage = _FakeStorageService();
      final fakeShare = _FakeShareService();

      await tester.runAsync(() async {
        final shiftsRepo = DriftShiftsRepository(db);
        final expensesRepo = DriftExpensesRepository(db);
        final todayMorning = DateTime(now.year, now.month, now.day, 9);

        // Today shift + fuel
        await shiftsRepo.logCompletedShift(
          vehicleId: AppDatabase.defaultVehicleId,
          startedAt: todayMorning,
          endedAt: todayMorning.add(const Duration(hours: 4)),
          startOdometerKm: 10000,
          endOdometerKm: 10100,
          grossEarningsMinor: 150000,
        );
        await expensesRepo.addFuelExpense(
          vehicleId: AppDatabase.defaultVehicleId,
          amountMinor: 50000,
          fuelQuantityMilliUnits: 3000,
          occurredAt: todayMorning.add(const Duration(hours: 2)),
        );

        // Older shift 2 months ago (only visible in All Time)
        final older = DateTime(now.year, now.month - 2, 15, 9);
        await shiftsRepo.logCompletedShift(
          vehicleId: AppDatabase.defaultVehicleId,
          startedAt: older,
          endedAt: older.add(const Duration(hours: 3)),
          startOdometerKm: 9800,
          endOdometerKm: 9900,
          grossEarningsMinor: 100000,
        );
      });

      String? clipboardText;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (
            MethodCall call,
          ) async {
            if (call.method == 'Clipboard.setData') {
              clipboardText =
                  (call.arguments as Map<Object?, Object?>)['text'] as String?;
            }
            return null;
          });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appDatabaseProvider.overrideWith((Ref ref) {
              ref.onDispose(db.close);
              return db;
            }),
            exportStorageServiceProvider.overrideWithValue(fakeStorage),
            shareServiceProvider.overrideWithValue(fakeShare),
          ],
          child: const RodaSaldoApp(),
        ),
      );
      await tester.pumpAndSettle();

      // Switch to Export tab
      await tester.tap(find.text('Export'));
      await tester.pumpAndSettle();

      // Default preset (This Week) shows 1 Shift & 1 Fuel Log
      expect(
        tester
            .widget<Text>(find.byKey(const Key('export_preview_counts')))
            .data,
        '1 Shifts · 1 Fuel Logs · 0 Expenses',
      );

      // Select Last Month (guaranteed empty since older shift is 2 months ago)
      await tester.ensureVisible(
        find.byKey(const Key('export_preset_lastMonth')),
      );
      await tester.tap(find.byKey(const Key('export_preset_lastMonth')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<Text>(find.byKey(const Key('export_preview_counts')))
            .data,
        '0 Shifts · 0 Fuel Logs · 0 Expenses',
      );
      final emptyButton = tester.widget<FilledButton>(
        find.byKey(const Key('export_excel_share_button')),
      );
      expect(emptyButton.onPressed, isNull);

      // Select All Time -> 2 Shifts · 1 Fuel Log
      await tester.ensureVisible(
        find.byKey(const Key('export_preset_allTime')),
      );
      await tester.tap(find.byKey(const Key('export_preset_allTime')));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<Text>(find.byKey(const Key('export_preview_counts')))
            .data,
        '2 Shifts · 1 Fuel Logs · 0 Expenses',
      );

      // Export & Share Excel (.xlsx)
      await tester.tap(find.byKey(const Key('export_excel_share_button')));
      await tester.pumpAndSettle();

      expect(fakeStorage.lastSavedBytes, isNotNull);
      expect(fakeShare.shareWorkbookCalls, 1);
      expect(fakeShare.lastSharedFilePath, '/tmp/RodaSaldo_test.xlsx');
      expect(fakeShare.lastSharedText, contains(r'Net Profit: $200.000'));

      final exportScroll = find
          .descendant(
            of: find.byType(ExportScreen),
            matching: find.byType(Scrollable),
          )
          .first;
      await tester.scrollUntilVisible(
        find.text('RodaSaldo_test.xlsx'),
        200,
        scrollable: exportScroll,
      );
      expect(find.text('RodaSaldo_test.xlsx'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byKey(const Key('export_share_text_button')),
        -200,
        scrollable: exportScroll,
      );

      // Test Share Text Recap & Copy Recap
      await tester.tap(find.byKey(const Key('export_share_text_button')));
      await tester.pumpAndSettle();
      expect(fakeShare.shareTextCalls, 1);

      await tester.tap(find.byKey(const Key('export_copy_recap_button')));
      await tester.pumpAndSettle();
      expect(clipboardText, contains(r'Gross Revenue: $250.000'));

      await disposeApp(tester);
    },
  );
}
