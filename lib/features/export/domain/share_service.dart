/// Result of invoking OS share functionality.
enum ShareOutcome { shared, dismissed, fallbackSavedOnly }

/// Structured response returned by [ShareService] so UI can handle desktop
/// fallbacks cleanly without crashing.
class ShareExecutionResult {
  const ShareExecutionResult({required this.outcome, this.message});

  final ShareOutcome outcome;
  final String? message;
}

/// Abstraction over OS share-sheet functionality (`share_plus`).
abstract interface class ShareService {
  /// Opens the native share sheet with the `.xlsx` file at [filePath].
  Future<ShareExecutionResult> shareWorkbook({
    required String filePath,
    required String subject,
    required String text,
  });

  /// Opens the native share sheet with a `.json` backup file at [filePath].
  Future<ShareExecutionResult> shareBackupFile({
    required String filePath,
    required String subject,
    required String text,
  });

  /// Opens the native share sheet with a plain-text settlement recap.
  Future<ShareExecutionResult> shareText({
    required String subject,
    required String text,
  });
}
