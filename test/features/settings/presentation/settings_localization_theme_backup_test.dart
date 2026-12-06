import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:rodasaldo/app.dart';
import 'package:rodasaldo/core/database/app_database.dart';
import 'package:rodasaldo/core/database/database_provider.dart';
import 'package:rodasaldo/features/expenses/domain/expense.dart';
import 'package:rodasaldo/features/export/domain/share_service.dart';
import 'package:rodasaldo/features/export/presentation/providers/export_providers.dart';
import 'package:rodasaldo/features/settings/domain/app_preferences.dart';
import 'package:rodasaldo/features/settings/domain/backup_codec.dart';
import 'package:rodasaldo/features/settings/domain/backup_service.dart';
import 'package:rodasaldo/features/settings/domain/vehicle_profile.dart';
import 'package:rodasaldo/features/settings/presentation/providers/backup_providers.dart';
import 'package:rodasaldo/features/settings/presentation/settings_screen.dart';
import 'package:rodasaldo/features/shifts/data/drift_shifts_repository.dart';
import 'package:rodasaldo/features/shifts/domain/shift.dart';

class _FakeBackupStorageService implements BackupStorageService {
  BackupBundle? lastSavedBundle;

  @override
  Future<SavedBackupFile> saveBackup(BackupBundle bundle) async {
    lastSavedBundle = bundle;
    return const SavedBackupFile(
      path: '/tmp/RodaSaldo_Backup_2026-12-05_1800.json',
      fileName: 'RodaSaldo_Backup_2026-12-05_1800.json',
    );
  }
}

class _FakeBackupFilePicker implements BackupFilePicker {
  PickedBackupFile? nextFile;

  @override
  Future<PickedBackupFile?> pickJsonBackupFile() async => nextFile;
}

class _FakeShareService implements ShareService {
  String? lastBackupPath;
  int shareBackupCalls = 0;

  @override
  Future<ShareExecutionResult> shareBackupFile({
    required String filePath,
    required String subject,
    required String text,
  }) async {
    shareBackupCalls += 1;
    lastBackupPath = filePath;
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }

  @override
  Future<ShareExecutionResult> shareText({
    required String subject,
    required String text,
  }) async {
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }

  @override
  Future<ShareExecutionResult> shareWorkbook({
    required String filePath,
    required String subject,
    required String text,
  }) async {
    return const ShareExecutionResult(outcome: ShareOutcome.shared);
  }
}

void main() {
  Future<void> disposeApp(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  }

  group('Settings Localization, Theme & JSON Backup/Restore', () {
    testWidgets(
      'switches theme mode & Spanish locale cleanly across Settings, Navigation, and Dashboard',
      (WidgetTester tester) async {
        final db = AppDatabase(NativeDatabase.memory());

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              appDatabaseProvider.overrideWith((Ref ref) {
                ref.onDispose(db.close);
                return db;
              }),
            ],
            child: const RodaSaldoApp(),
          ),
        );
        await tester.pumpAndSettle();

        // Starts in English / System theme
        expect(find.text('Net Profit'), findsOneWidget);
        expect(find.text('Start Shift'), findsOneWidget);

        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();

        // Switch theme to Dark
        await tester.tap(find.text('Dark'));
        await tester.pumpAndSettle();
        final materialAppDark = tester.widget<MaterialApp>(
          find.byType(MaterialApp),
        );
        expect(materialAppDark.themeMode, ThemeMode.dark);

        // Switch language to Español
        await tester.tap(find.text('Español'));
        await tester.pumpAndSettle();

        // Navigation bar & Settings screen immediately update to Spanish
        expect(find.text('Ajustes'), findsWidgets);
        expect(find.text('Panel'), findsOneWidget);
        expect(find.text('Turnos'), findsOneWidget);
        expect(find.text('Gastos'), findsOneWidget);
        expect(find.text('Exportar'), findsOneWidget);
        expect(find.text('Apariencia e Idioma'), findsOneWidget);
        expect(find.text('Perfil del Vehículo'), findsOneWidget);

        // Navigate back to Dashboard and verify Spanish KPIs
        await tester.tap(find.text('Panel'));
        await tester.pumpAndSettle();
        expect(find.text('Utilidad Neta'), findsOneWidget);
        expect(find.text('Ingresos Brutos'), findsOneWidget);
        expect(find.text('Iniciar turno'), findsOneWidget);

        // Verify persisted preferences in DB
        final savedPrefs = await db.select(db.appPreferences).getSingle();
        expect(savedPrefs.themeMode, AppThemePreference.dark.sqlValue);
        expect(savedPrefs.localeCode, AppLocalePreference.es.sqlValue);

        await disposeApp(tester);
      },
    );

    testWidgets(
      'creates backup, rejects malformed restore JSON, and restores valid backup via preview dialog',
      (WidgetTester tester) async {
        final db = AppDatabase(NativeDatabase.memory());
        final fakeStorage = _FakeBackupStorageService();
        final fakePicker = _FakeBackupFilePicker();
        final fakeShare = _FakeShareService();

        await tester.runAsync(() async {
          final shiftsRepo = DriftShiftsRepository(db);
          await shiftsRepo.logCompletedShift(
            vehicleId: AppDatabase.defaultVehicleId,
            startedAt: DateTime(2026, 12, 4, 8),
            endedAt: DateTime(2026, 12, 4, 14),
            startOdometerKm: 1000,
            endOdometerKm: 1100,
            grossEarningsMinor: 120000,
          );
        });

        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (
              MethodCall call,
            ) async {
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
              backupStorageServiceProvider.overrideWithValue(fakeStorage),
              backupFilePickerProvider.overrideWithValue(fakePicker),
              shareServiceProvider.overrideWithValue(fakeShare),
            ],
            child: const RodaSaldoApp(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Settings'));
        await tester.pumpAndSettle();

        final settingsScroll = find
            .descendant(
              of: find.byType(SettingsScreen),
              matching: find.byType(Scrollable),
            )
            .first;

        await tester.scrollUntilVisible(
          find.byKey(const Key('settings_app_version_text')),
          300,
          scrollable: settingsScroll,
        );
        await tester.ensureVisible(
          find.byKey(const Key('settings_create_backup_button')),
        );
        expect(find.text('Never'), findsOneWidget);
        expect(
          find.text('1 shifts · 0 expenses stored locally'),
          findsOneWidget,
        );

        // Create backup -> saves & shares & updates lastBackupAt
        await tester.tap(
          find.byKey(const Key('settings_create_backup_button')),
        );
        await tester.pumpAndSettle();
        expect(fakeShare.shareBackupCalls, 1);
        expect(
          fakeShare.lastBackupPath,
          '/tmp/RodaSaldo_Backup_2026-12-05_1800.json',
        );
        expect(find.text('Never'), findsNothing);

        // Attempt restore with invalid JSON -> error snackbar, no dialog
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
        fakePicker.nextFile = const PickedBackupFile(
          name: 'bad.json',
          contents: '{broken',
        );
        await tester.ensureVisible(
          find.byKey(const Key('settings_restore_backup_button')),
        );
        await tester.tap(
          find.byKey(const Key('settings_restore_backup_button')),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('Restore failed: Selected file is not valid JSON.'),
          findsOneWidget,
        );

        // Attempt restore with valid JSON -> preview confirmation dialog -> atomic restore
        final now = DateTime.utc(2026, 12, 5, 12, 0);
        final restoreBundle = BackupBundle(
          formatVersion: 1,
          appId: BackupCodec.expectedAppId,
          exportedAt: now,
          vehicleProfiles: <VehicleProfile>[
            VehicleProfile(
              id: 'veh-restored',
              name: 'Hyundai i10 Restored',
              plate: 'RES999',
              driverName: 'Luis',
              ownerName: 'Marta',
              currencyCode: 'COP',
              currencySymbol: r'$',
              fuelUnit: FuelUnit.gal,
              splitMode: SplitMode.percentageNet,
              ownerShareBps: 5000,
              fixedDailyQuotaMinor: 0,
              currentOdometerKm: 55500,
              createdAt: now,
              updatedAt: now,
            ),
          ],
          shifts: <Shift>[
            Shift(
              id: 's-r1',
              vehicleId: 'veh-restored',
              status: ShiftStatus.closed,
              startedAt: DateTime.utc(2026, 12, 3, 7),
              endedAt: DateTime.utc(2026, 12, 3, 15),
              startOdometerKm: 55300,
              endOdometerKm: 55420,
              grossEarningsMinor: 160000,
              cashEarningsMinor: 100000,
              digitalEarningsMinor: 60000,
              tipsMinor: 0,
              platform: 'InDrive',
              createdAt: now,
              updatedAt: now,
            ),
            Shift(
              id: 's-r2',
              vehicleId: 'veh-restored',
              status: ShiftStatus.closed,
              startedAt: DateTime.utc(2026, 12, 4, 7),
              endedAt: DateTime.utc(2026, 12, 4, 15),
              startOdometerKm: 55420,
              endOdometerKm: 55500,
              grossEarningsMinor: 140000,
              cashEarningsMinor: 90000,
              digitalEarningsMinor: 50000,
              tipsMinor: 0,
              platform: 'Uber',
              createdAt: now,
              updatedAt: now,
            ),
          ],
          expenses: <Expense>[
            Expense(
              id: 'e-r1',
              vehicleId: 'veh-restored',
              shiftId: 's-r1',
              category: ExpenseCategory.fuel,
              amountMinor: 45000,
              occurredAt: DateTime.utc(2026, 12, 3, 12),
              odometerKm: 55380,
              fuelQuantityMilliUnits: 3000,
              fuelUnitPriceMinor: 15000,
              isFullTank: true,
              paidBy: ExpensePaidBy.carCash,
              createdAt: now,
              updatedAt: now,
            ),
          ],
        );
        fakePicker.nextFile = PickedBackupFile(
          name: 'valid_backup.json',
          contents: BackupCodec.encode(restoreBundle),
        );

        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
        await tester.ensureVisible(
          find.byKey(const Key('settings_restore_backup_button')),
        );
        await tester.tap(
          find.byKey(const Key('settings_restore_backup_button')),
        );
        await tester.pumpAndSettle();

        // Preview confirmation dialog shown
        expect(find.text('Restore Backup?'), findsOneWidget);
        expect(
          find.text('Vehicle: Hyundai i10 Restored (RES999)'),
          findsOneWidget,
        );
        expect(find.text('Records: 2 shifts · 1 expenses'), findsOneWidget);

        await tester.tap(
          find.byKey(const Key('settings_confirm_restore_button')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Restored 2 shifts and 1 expenses.'), findsOneWidget);
        expect(
          find.text('2 shifts · 1 expenses stored locally'),
          findsOneWidget,
        );

        await disposeApp(tester);
      },
    );
  });
}
