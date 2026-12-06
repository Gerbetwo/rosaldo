import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/database_provider.dart';
import '../../../dashboard/presentation/providers/dashboard_providers.dart';
import '../../../export/domain/share_service.dart';
import '../../../export/presentation/providers/export_providers.dart';
import '../../data/backup_file_service.dart';
import '../../data/drift_backup_repository.dart';
import '../../domain/backup_codec.dart';
import '../../domain/backup_service.dart';
import 'settings_providers.dart';

/// Outcome returned after creating and sharing a local JSON backup.
class BackupActionOutcome {
  const BackupActionOutcome({
    required this.savedFile,
    required this.shareOutcome,
  });

  final SavedBackupFile savedFile;
  final ShareOutcome shareOutcome;
}

/// Provides the transactional Drift [BackupRepository].
final Provider<BackupRepository> backupRepositoryProvider =
    Provider<BackupRepository>((Ref ref) {
      return DriftBackupRepository(ref.watch(appDatabaseProvider));
    });

/// Provides local storage persistence for `.json` backups.
final Provider<BackupStorageService> backupStorageServiceProvider =
    Provider<BackupStorageService>((Ref ref) {
      return BackupFileService();
    });

/// Provides the native OS file picker for selecting `.json` backups.
final Provider<BackupFilePicker> backupFilePickerProvider =
    Provider<BackupFilePicker>((Ref ref) {
      return NativeBackupFilePicker();
    });

/// Orchestrates offline JSON backup export, file picking/validation, and atomic restore.
class BackupController extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  /// Creates `RodaSaldo_Backup_<YYYY-MM-DD_HHmm>.json`, updates `lastBackupAt`,
  /// and invokes the OS share sheet.
  Future<BackupActionOutcome?> createAndShareBackup({
    required String shareSubject,
    required String shareText,
  }) async {
    state = const AsyncLoading<void>();
    BackupActionOutcome? outcome;

    final result = await AsyncValue.guard<void>(() async {
      final now = ref.read(clockProvider)();
      final bundle = await ref
          .read(backupRepositoryProvider)
          .exportSnapshot(exportedAt: now);
      final savedFile = await ref
          .read(backupStorageServiceProvider)
          .saveBackup(bundle);

      await ref.read(preferencesRepositoryProvider).setLastBackupAt(now);

      final shareResult = await ref
          .read(shareServiceProvider)
          .shareBackupFile(
            filePath: savedFile.path,
            subject: shareSubject,
            text: shareText,
          );

      outcome = BackupActionOutcome(
        savedFile: savedFile,
        shareOutcome: shareResult.outcome,
      );
    });

    if (ref.mounted) {
      state = result;
    }
    return outcome;
  }

  /// Opens the `.json` file picker and validates the payload via [BackupCodec.decode]
  /// before touching the database. Returns `null` if cancelled.
  Future<BackupBundle?> pickAndValidateBackup() async {
    final picked = await ref
        .read(backupFilePickerProvider)
        .pickJsonBackupFile();
    if (picked == null) {
      return null;
    }
    return BackupCodec.decode(picked.contents);
  }

  /// Atomically replaces local records with [bundle].
  Future<bool> restoreBackup(BackupBundle bundle) async {
    state = const AsyncLoading<void>();
    final result = await AsyncValue.guard<void>(() async {
      await ref.read(backupRepositoryProvider).restoreSnapshot(bundle);
    });
    if (ref.mounted) {
      state = result;
    }
    return !result.hasError;
  }
}

final AsyncNotifierProvider<BackupController, void> backupControllerProvider =
    AsyncNotifierProvider<BackupController, void>(BackupController.new);
