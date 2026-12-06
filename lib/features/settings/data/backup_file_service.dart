import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../domain/backup_codec.dart';
import '../domain/backup_service.dart';

/// Persists JSON backup files under `<appDocumentsDir>/backups/`.
class BackupFileService implements BackupStorageService {
  BackupFileService({Future<Directory> Function()? baseDirectoryProvider})
    : _baseDirectoryProvider =
          baseDirectoryProvider ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _baseDirectoryProvider;

  static final DateFormat _filenameFormat = DateFormat('yyyy-MM-dd_HHmm');

  /// Builds a deterministic backup filename for [timestamp].
  static String buildFileName(DateTime timestamp) {
    return 'RodaSaldo_Backup_${_filenameFormat.format(timestamp)}.json';
  }

  @override
  Future<SavedBackupFile> saveBackup(BackupBundle bundle) async {
    final baseDir = await _baseDirectoryProvider();
    final backupsDir = Directory(p.join(baseDir.path, 'backups'));
    if (!backupsDir.existsSync()) {
      await backupsDir.create(recursive: true);
    }

    final fileName = buildFileName(bundle.exportedAt);
    final targetPath = p.join(backupsDir.path, fileName);
    final file = File(targetPath);
    final encoded = BackupCodec.encode(bundle);
    await file.writeAsString(encoded, encoding: utf8, flush: true);

    return SavedBackupFile(path: file.path, fileName: fileName);
  }
}

/// Platform `.json` picker backed by `file_picker` v13.
class NativeBackupFilePicker implements BackupFilePicker {
  @override
  Future<PickedBackupFile?> pickJsonBackupFile() async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: const <String>['json'],
    );
    if (picked == null) {
      return null;
    }

    final bytes = await picked.readAsBytes();
    final contents = utf8.decode(bytes);
    return PickedBackupFile(name: picked.name, contents: contents);
  }
}
