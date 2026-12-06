import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../domain/share_service.dart';

/// Native OS share implementation powered by `share_plus` v13.
class NativeShareService implements ShareService {
  static const String _xlsxMimeType =
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';
  static const String _jsonMimeType = 'application/json';

  @override
  Future<ShareExecutionResult> shareWorkbook({
    required String filePath,
    required String subject,
    required String text,
  }) {
    return _shareFile(
      filePath: filePath,
      mimeType: _xlsxMimeType,
      subject: subject,
      text: text,
      savedPrefix: 'Saved Excel report',
    );
  }

  @override
  Future<ShareExecutionResult> shareBackupFile({
    required String filePath,
    required String subject,
    required String text,
  }) {
    return _shareFile(
      filePath: filePath,
      mimeType: _jsonMimeType,
      subject: subject,
      text: text,
      savedPrefix: 'Saved JSON backup',
    );
  }

  Future<ShareExecutionResult> _shareFile({
    required String filePath,
    required String mimeType,
    required String subject,
    required String text,
    required String savedPrefix,
  }) async {
    try {
      final result = await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[XFile(filePath, mimeType: mimeType)],
          subject: subject,
          text: text,
        ),
      );
      return switch (result.status) {
        ShareResultStatus.success => const ShareExecutionResult(
          outcome: ShareOutcome.shared,
        ),
        ShareResultStatus.dismissed => const ShareExecutionResult(
          outcome: ShareOutcome.dismissed,
        ),
        ShareResultStatus.unavailable => ShareExecutionResult(
          outcome: ShareOutcome.fallbackSavedOnly,
          message: '$savedPrefix at $filePath',
        ),
      };
    } on UnimplementedError {
      return ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message: '$savedPrefix at $filePath',
      );
    } on MissingPluginException {
      return ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message: '$savedPrefix at $filePath',
      );
    } on Exception {
      return ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message: '$savedPrefix at $filePath',
      );
    }
  }

  @override
  Future<ShareExecutionResult> shareText({
    required String subject,
    required String text,
  }) async {
    try {
      final result = await SharePlus.instance.share(
        ShareParams(text: text, subject: subject),
      );
      return switch (result.status) {
        ShareResultStatus.success => const ShareExecutionResult(
          outcome: ShareOutcome.shared,
        ),
        ShareResultStatus.dismissed => const ShareExecutionResult(
          outcome: ShareOutcome.dismissed,
        ),
        ShareResultStatus.unavailable => const ShareExecutionResult(
          outcome: ShareOutcome.fallbackSavedOnly,
          message: 'Share sheet unavailable; use Copy Recap instead.',
        ),
      };
    } on UnimplementedError {
      return const ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message:
            'Share sheet unavailable on this platform; recap ready to copy.',
      );
    } on MissingPluginException {
      return const ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message:
            'Share sheet unavailable on this platform; recap ready to copy.',
      );
    } on Exception {
      return const ShareExecutionResult(
        outcome: ShareOutcome.fallbackSavedOnly,
        message: 'Could not open OS share app; use Copy Recap instead.',
      );
    }
  }
}
