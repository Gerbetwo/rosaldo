/// Metadata describing a locally persisted `.xlsx` export file.
class SavedExportFile {
  const SavedExportFile({
    required this.path,
    required this.fileName,
    required this.sizeBytes,
    required this.modifiedAt,
  });

  final String path;
  final String fileName;
  final int sizeBytes;
  final DateTime modifiedAt;

  /// Human-readable file size (`e.g., 14.2 KB`).
  String get formattedSize {
    if (sizeBytes < 1024) {
      return '$sizeBytes B';
    }
    final kb = sizeBytes / 1024.0;
    if (kb < 1024) {
      return '${kb.toStringAsFixed(1)} KB';
    }
    final mb = kb / 1024.0;
    return '${mb.toStringAsFixed(2)} MB';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SavedExportFile &&
            other.path == path &&
            other.fileName == fileName &&
            other.sizeBytes == sizeBytes &&
            other.modifiedAt == modifiedAt;
  }

  @override
  int get hashCode => Object.hash(path, fileName, sizeBytes, modifiedAt);
}
