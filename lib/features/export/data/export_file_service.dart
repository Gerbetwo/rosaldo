import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../core/utils/date_helpers.dart';
import '../domain/export_report_data.dart';
import '../domain/export_storage_service.dart';
import '../domain/saved_export_file.dart';

/// Persists generated `.xlsx` reports under `<appDocumentsDir>/exports/`.
class ExportFileService implements ExportStorageService {
  ExportFileService({Future<Directory> Function()? baseDirectoryProvider})
    : _baseDirectoryProvider =
          baseDirectoryProvider ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _baseDirectoryProvider;

  Future<Directory> _exportsDirectory() async {
    final baseDir = await _baseDirectoryProvider();
    final exportsDir = Directory(p.join(baseDir.path, 'exports'));
    if (!exportsDir.existsSync()) {
      await exportsDir.create(recursive: true);
    }
    return exportsDir;
  }

  /// Builds a sanitized deterministic `.xlsx` filename for [data].
  static String buildFileName(ExportReportData data) {
    final rawIdentifier =
        (data.profile.plate != null && data.profile.plate!.trim().isNotEmpty)
        ? data.profile.plate!.trim()
        : data.profile.name.trim();

    var sanitized = rawIdentifier
        .replaceAll(RegExp(r'[^A-Za-z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    if (sanitized.isEmpty) {
      sanitized = 'Vehicle';
    }

    final (:DateTime start, :DateTime end) = _resolveFilenameDates(data);
    final startStr = DateHelpers.formatIsoDate(start);
    final endStr = DateHelpers.formatIsoDate(end);

    return 'RodaSaldo_${sanitized}_${startStr}_to_$endStr.xlsx';
  }

  static ({DateTime start, DateTime end}) _resolveFilenameDates(
    ExportReportData data,
  ) {
    if (data.dateRange.start != null && data.dateRange.end != null) {
      return (start: data.dateRange.start!, end: data.dateRange.end!);
    }

    DateTime? earliest;
    DateTime? latest;

    for (final s in data.shifts) {
      final ts = s.shift.startedAt;
      if (earliest == null || ts.isBefore(earliest)) earliest = ts;
      if (latest == null || ts.isAfter(latest)) latest = ts;
    }
    for (final e in data.expenses) {
      final ts = e.expense.occurredAt;
      if (earliest == null || ts.isBefore(earliest)) earliest = ts;
      if (latest == null || ts.isAfter(latest)) latest = ts;
    }

    return (
      start: earliest ?? data.generatedAt,
      end: latest ?? data.generatedAt,
    );
  }

  @override
  Future<SavedExportFile> saveWorkbook({
    required Uint8List bytes,
    required ExportReportData reportData,
  }) async {
    final dir = await _exportsDirectory();
    final fileName = buildFileName(reportData);
    final targetPath = p.join(dir.path, fileName);
    final file = File(targetPath);
    await file.writeAsBytes(bytes, flush: true);
    final stat = await file.stat();
    return SavedExportFile(
      path: file.path,
      fileName: fileName,
      sizeBytes: stat.size,
      modifiedAt: stat.modified,
    );
  }

  @override
  Future<List<SavedExportFile>> listSavedReports() async {
    final dir = await _exportsDirectory();
    if (!dir.existsSync()) {
      return const <SavedExportFile>[];
    }

    final files = <SavedExportFile>[];
    await for (final FileSystemEntity entity in dir.list()) {
      if (entity is! File) {
        continue;
      }
      if (p.extension(entity.path).toLowerCase() != '.xlsx') {
        continue;
      }
      final stat = await entity.stat();
      files.add(
        SavedExportFile(
          path: entity.path,
          fileName: p.basename(entity.path),
          sizeBytes: stat.size,
          modifiedAt: stat.modified,
        ),
      );
    }

    files.sort(
      (SavedExportFile a, SavedExportFile b) =>
          b.modifiedAt.compareTo(a.modifiedAt),
    );
    return files;
  }

  @override
  Future<void> deleteReport(String filePath) async {
    final file = File(filePath);
    if (file.existsSync()) {
      await file.delete();
    }
  }
}
