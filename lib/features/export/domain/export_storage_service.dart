import 'dart:typed_data';

import 'export_report_data.dart';
import 'saved_export_file.dart';

/// Contract for persisting and managing generated `.xlsx` reports locally.
abstract interface class ExportStorageService {
  /// Writes [bytes] into the app's local exports directory and returns metadata.
  Future<SavedExportFile> saveWorkbook({
    required Uint8List bytes,
    required ExportReportData reportData,
  });

  /// Lists locally saved `.xlsx` report files sorted newest-first.
  Future<List<SavedExportFile>> listSavedReports();

  /// Deletes the saved report at [filePath].
  Future<void> deleteReport(String filePath);
}
