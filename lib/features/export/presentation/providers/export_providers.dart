import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../dashboard/presentation/providers/dashboard_providers.dart';
import '../../../expenses/domain/expense.dart';
import '../../../expenses/presentation/providers/expenses_providers.dart';
import '../../../settings/domain/vehicle_profile.dart';
import '../../../settings/presentation/providers/settings_providers.dart';
import '../../../shifts/domain/shift.dart';
import '../../../shifts/presentation/providers/shifts_providers.dart';
import '../../data/excel_report_generator.dart';
import '../../data/export_file_service.dart';
import '../../data/native_share_service.dart';
import '../../domain/export_date_range.dart';
import '../../domain/export_report_builder.dart';
import '../../domain/export_report_data.dart';
import '../../domain/export_storage_service.dart';
import '../../domain/saved_export_file.dart';
import '../../domain/share_service.dart';
import '../../domain/text_summary_formatter.dart';

/// Feedback returned to the UI after an export or share action completes.
class ExportActionFeedback {
  const ExportActionFeedback({
    required this.message,
    this.savedFile,
    this.fallbackCopyPayload,
  });

  final String message;
  final SavedExportFile? savedFile;
  final String? fallbackCopyPayload;
}

/// Provides the local `.xlsx` file storage service.
final Provider<ExportStorageService> exportStorageServiceProvider =
    Provider<ExportStorageService>((Ref ref) {
      return ExportFileService();
    });

/// Provides the native OS share service.
final Provider<ShareService> shareServiceProvider = Provider<ShareService>((
  Ref ref,
) {
  return NativeShareService();
});

/// Holds the active [ExportDateRange] selected on the Export screen.
class SelectedExportRangeNotifier extends Notifier<ExportDateRange> {
  @override
  ExportDateRange build() {
    final now = ref.read(clockProvider)();
    return ExportDateRange.fromPreset(ExportPreset.thisWeek, referenceNow: now);
  }

  void selectPreset(ExportPreset preset) {
    final now = ref.read(clockProvider)();
    state = ExportDateRange.fromPreset(preset, referenceNow: now);
  }

  void selectCustomRange({required DateTime start, required DateTime end}) {
    state = ExportDateRange.custom(start: start, end: end);
  }
}

final NotifierProvider<SelectedExportRangeNotifier, ExportDateRange>
selectedExportRangeProvider =
    NotifierProvider<SelectedExportRangeNotifier, ExportDateRange>(
      SelectedExportRangeNotifier.new,
    );

/// Derived report snapshot combining vehicle profile, shifts, expenses, and
/// the selected export date range.
final Provider<AsyncValue<ExportReportData>> exportReportDataProvider =
    Provider<AsyncValue<ExportReportData>>((Ref ref) {
      final range = ref.watch(selectedExportRangeProvider);
      final profileAsync = ref.watch(vehicleProfileProvider);
      final shiftsAsync = ref.watch(shiftsStreamProvider);
      final expensesAsync = ref.watch(expensesStreamProvider);
      final now = ref.watch(clockProvider)();

      if (profileAsync.hasError) {
        return AsyncValue<ExportReportData>.error(
          profileAsync.error!,
          profileAsync.stackTrace ?? StackTrace.current,
        );
      }
      if (shiftsAsync.hasError) {
        return AsyncValue<ExportReportData>.error(
          shiftsAsync.error!,
          shiftsAsync.stackTrace ?? StackTrace.current,
        );
      }
      if (expensesAsync.hasError) {
        return AsyncValue<ExportReportData>.error(
          expensesAsync.error!,
          expensesAsync.stackTrace ?? StackTrace.current,
        );
      }

      final VehicleProfile? profile = profileAsync.value;
      final List<Shift>? shifts = shiftsAsync.value;
      final List<Expense>? expenses = expensesAsync.value;

      if (profile == null || shifts == null || expenses == null) {
        return const AsyncValue<ExportReportData>.loading();
      }

      return AsyncValue<ExportReportData>.data(
        ExportReportBuilder.build(
          profile: profile,
          allShifts: shifts,
          allExpenses: expenses,
          dateRange: range,
          generatedAt: now,
        ),
      );
    });

/// Manages the list of locally saved `.xlsx` report files.
class SavedExportsNotifier extends AsyncNotifier<List<SavedExportFile>> {
  @override
  Future<List<SavedExportFile>> build() {
    return ref.watch(exportStorageServiceProvider).listSavedReports();
  }

  Future<void> refresh() async {
    state = const AsyncLoading<List<SavedExportFile>>();
    final next = await AsyncValue.guard<List<SavedExportFile>>(
      () => ref.read(exportStorageServiceProvider).listSavedReports(),
    );
    if (ref.mounted) {
      state = next;
    }
  }

  Future<void> deleteReport(String filePath) async {
    await ref.read(exportStorageServiceProvider).deleteReport(filePath);
    await refresh();
  }
}

final AsyncNotifierProvider<SavedExportsNotifier, List<SavedExportFile>>
savedExportsProvider =
    AsyncNotifierProvider<SavedExportsNotifier, List<SavedExportFile>>(
      SavedExportsNotifier.new,
    );

/// Executes generate -> save -> share workflows cleanly via Riverpod 3 [AsyncNotifier].
class ExportController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Generates a 4-sheet `.xlsx` report, saves it locally, and triggers OS share.
  Future<ExportActionFeedback?> exportAndShare(ExportReportData data) async {
    state = const AsyncLoading<void>();
    ExportActionFeedback? feedback;

    final result = await AsyncValue.guard<void>(() async {
      final bytes = ExcelReportGenerator.generate(data);
      final storage = ref.read(exportStorageServiceProvider);
      final savedFile = await storage.saveWorkbook(
        bytes: bytes,
        reportData: data,
      );

      await ref.read(savedExportsProvider.notifier).refresh();

      final subject = TextSummaryFormatter.formatSubject(data);
      final summary = TextSummaryFormatter.format(data);
      final shareResult = await ref
          .read(shareServiceProvider)
          .shareWorkbook(
            filePath: savedFile.path,
            subject: subject,
            text: summary,
          );

      feedback = switch (shareResult.outcome) {
        ShareOutcome.shared => ExportActionFeedback(
          message: 'Shared ${savedFile.fileName}',
          savedFile: savedFile,
        ),
        ShareOutcome.dismissed => ExportActionFeedback(
          message: 'Saved ${savedFile.fileName}',
          savedFile: savedFile,
        ),
        ShareOutcome.fallbackSavedOnly => ExportActionFeedback(
          message:
              shareResult.message ?? 'Saved Excel report at ${savedFile.path}',
          savedFile: savedFile,
          fallbackCopyPayload: savedFile.path,
        ),
      };
    });

    if (ref.mounted) {
      state = result;
    }
    return feedback;
  }

  /// Re-shares a previously saved `.xlsx` file.
  Future<ExportActionFeedback?> reshareSavedFile(SavedExportFile file) async {
    state = const AsyncLoading<void>();
    ExportActionFeedback? feedback;

    final result = await AsyncValue.guard<void>(() async {
      final shareResult = await ref
          .read(shareServiceProvider)
          .shareWorkbook(
            filePath: file.path,
            subject: 'RodaSaldo Report: ${file.fileName}',
            text: 'RodaSaldo Excel Report (${file.fileName})',
          );

      feedback = switch (shareResult.outcome) {
        ShareOutcome.shared => ExportActionFeedback(
          message: 'Shared ${file.fileName}',
          savedFile: file,
        ),
        ShareOutcome.dismissed => ExportActionFeedback(
          message: 'Share closed (${file.fileName})',
          savedFile: file,
        ),
        ShareOutcome.fallbackSavedOnly => ExportActionFeedback(
          message: shareResult.message ?? 'Report saved at ${file.path}',
          savedFile: file,
          fallbackCopyPayload: file.path,
        ),
      };
    });

    if (ref.mounted) {
      state = result;
    }
    return feedback;
  }

  /// Opens the native share sheet with a plain-text settlement recap.
  Future<ExportActionFeedback?> shareTextRecap(ExportReportData data) async {
    state = const AsyncLoading<void>();
    ExportActionFeedback? feedback;

    final result = await AsyncValue.guard<void>(() async {
      final subject = TextSummaryFormatter.formatSubject(data);
      final text = TextSummaryFormatter.format(data);
      final shareResult = await ref
          .read(shareServiceProvider)
          .shareText(subject: subject, text: text);

      feedback = switch (shareResult.outcome) {
        ShareOutcome.shared => const ExportActionFeedback(
          message: 'Text recap shared.',
        ),
        ShareOutcome.dismissed => const ExportActionFeedback(
          message: 'Share cancelled.',
        ),
        ShareOutcome.fallbackSavedOnly => ExportActionFeedback(
          message:
              shareResult.message ??
              'Share unavailable; settlement recap copied to clipboard.',
          fallbackCopyPayload: text,
        ),
      };
    });

    if (ref.mounted) {
      state = result;
    }
    return feedback;
  }

  /// Deletes a locally saved report file.
  Future<void> deleteSavedFile(SavedExportFile file) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(() async {
      await ref.read(savedExportsProvider.notifier).deleteReport(file.path);
    });
    if (ref.mounted) {
      state = result;
    }
  }
}

final AsyncNotifierProvider<ExportController, void> exportControllerProvider =
    AsyncNotifierProvider<ExportController, void>(ExportController.new);
