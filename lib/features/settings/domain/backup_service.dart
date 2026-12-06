import 'backup_codec.dart';

/// Metadata of a locally saved `.json` backup file.
class SavedBackupFile {
  const SavedBackupFile({required this.path, required this.fileName});

  final String path;
  final String fileName;
}

/// Content of a user-selected JSON backup file ready for decoding.
class PickedBackupFile {
  const PickedBackupFile({required this.name, required this.contents});

  final String name;
  final String contents;
}

/// Repository contract for exporting snapshots and executing transactional restores.
abstract interface class BackupRepository {
  /// Reads all vehicle profiles, shifts, and expenses into a consistent snapshot.
  Future<BackupBundle> exportSnapshot({DateTime? exportedAt});

  /// Replaces all local vehicle, shift, and expense records inside a single
  /// atomic database transaction.
  Future<void> restoreSnapshot(BackupBundle bundle);
}

/// Abstraction over saving JSON backup files to local application storage.
abstract interface class BackupStorageService {
  /// Serializes and writes [bundle] to `RodaSaldo_Backup_<YYYY-MM-DD_HHmm>.json`.
  Future<SavedBackupFile> saveBackup(BackupBundle bundle);
}

/// Abstraction over selecting a `.json` backup file from the device/desktop.
abstract interface class BackupFilePicker {
  /// Opens a file chooser filtered to `.json` and returns its decoded UTF-8 contents,
  /// or `null` if the user cancelled.
  Future<PickedBackupFile?> pickJsonBackupFile();
}
