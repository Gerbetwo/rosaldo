import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../l10n/l10n_extensions.dart';
import '../domain/export_date_range.dart';
import '../domain/export_report_data.dart';
import '../domain/saved_export_file.dart';
import '../domain/text_summary_formatter.dart';
import 'export_labels_l10n.dart';
import 'providers/export_providers.dart';

/// Offline-first 4-sheet Excel (.xlsx) export, recap sharing, and recent reports.
class ExportScreen extends ConsumerWidget {
  const ExportScreen({super.key});

  Future<void> _handlePresetSelected(
    BuildContext context,
    WidgetRef ref,
    ExportPreset preset,
    ExportDateRange currentRange,
  ) async {
    if (preset != ExportPreset.custom) {
      ref.read(selectedExportRangeProvider.notifier).selectPreset(preset);
      return;
    }

    final now = DateTime.now();
    final initialStart =
        currentRange.start ?? now.subtract(const Duration(days: 6));
    final initialEnd = currentRange.end ?? now;

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: now.add(const Duration(days: 1)),
      initialDateRange: DateTimeRange(start: initialStart, end: initialEnd),
    );
    if (picked == null) {
      return;
    }
    ref
        .read(selectedExportRangeProvider.notifier)
        .selectCustomRange(start: picked.start, end: picked.end);
  }

  Future<void> _handleActionFeedback(
    BuildContext context,
    WidgetRef ref,
    ExportActionFeedback? feedback,
  ) async {
    if (!context.mounted) {
      return;
    }
    if (feedback != null) {
      if (feedback.fallbackCopyPayload != null) {
        await Clipboard.setData(
          ClipboardData(text: feedback.fallbackCopyPayload!),
        );
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(feedback.message)));
      }
      return;
    }

    final error = ref.read(exportControllerProvider).error;
    if (error != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.exportFailedSnackbar('$error'))),
      );
    }
  }

  Future<void> _copyRecap(BuildContext context, ExportReportData data) async {
    final l10n = context.l10n;
    final labels = buildLocalizedExportLabels(l10n);
    final recap = TextSummaryFormatter.format(data, labels: labels);
    await Clipboard.setData(ClipboardData(text: recap));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.exportRecapCopiedSnackbar)));
    }
  }

  Future<void> _confirmDeleteSavedFile(
    BuildContext context,
    WidgetRef ref,
    SavedExportFile file,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.exportDeleteDialogTitle),
          content: Text(l10n.exportDeleteDialogBody(file.fileName)),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.commonDelete),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    await ref.read(exportControllerProvider.notifier).deleteSavedFile(file);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.exportDeletedSnackbar(file.fileName))),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final labels = buildLocalizedExportLabels(l10n);
    final selectedRange = ref.watch(selectedExportRangeProvider);
    final reportAsync = ref.watch(exportReportDataProvider);
    final savedExportsAsync = ref.watch(savedExportsProvider);
    final controllerState = ref.watch(exportControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.exportTitle)),
      body: reportAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l10n.exportLoadError('$error')),
          ),
        ),
        data: (ExportReportData data) {
          final isBusy = controllerState.isLoading;
          final colorScheme = Theme.of(context).colorScheme;
          final readableRange = data.dateRange.formatReadableLocalized(l10n);

          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: <Widget>[
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ExportPreset.values.map((ExportPreset preset) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          key: Key('export_preset_${preset.name}'),
                          label: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Text(preset.localizedLabel(l10n)),
                          ),
                          selected: selectedRange.preset == preset,
                          onSelected: (_) => _handlePresetSelected(
                            context,
                            ref,
                            preset,
                            selectedRange,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.date_range,
                      size: 16,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      readableRange,
                      key: const Key('export_active_range_label'),
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _ExportPreviewCard(data: data, readableRange: readableRange),
                const SizedBox(height: 16),
                FilledButton.icon(
                  key: const Key('export_excel_share_button'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 54),
                  ),
                  onPressed: (!data.hasData || isBusy)
                      ? null
                      : () async {
                          final feedback = await ref
                              .read(exportControllerProvider.notifier)
                              .exportAndShare(data, labels: labels);
                          if (context.mounted) {
                            await _handleActionFeedback(context, ref, feedback);
                          }
                        },
                  icon: isBusy
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.table_view),
                  label: Text(
                    isBusy
                        ? l10n.exportGeneratingButton
                        : l10n.exportExcelShareButton,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('export_share_text_button'),
                        onPressed: (!data.hasData || isBusy)
                            ? null
                            : () async {
                                final feedback = await ref
                                    .read(exportControllerProvider.notifier)
                                    .shareTextRecap(data, labels: labels);
                                if (context.mounted) {
                                  await _handleActionFeedback(
                                    context,
                                    ref,
                                    feedback,
                                  );
                                }
                              },
                        icon: const Icon(Icons.share),
                        label: Text(l10n.exportShareTextButton),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('export_copy_recap_button'),
                        onPressed: !data.hasData
                            ? null
                            : () => _copyRecap(context, data),
                        icon: const Icon(Icons.copy),
                        label: Text(l10n.exportCopyRecapButton),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.exportRecentTitle,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                savedExportsAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (Object error, StackTrace stackTrace) => Card.outlined(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(l10n.exportRecentLoadError('$error')),
                    ),
                  ),
                  data: (List<SavedExportFile> files) {
                    if (files.isEmpty) {
                      return Card.outlined(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            l10n.exportRecentEmpty,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: files.map((SavedExportFile file) {
                        return _SavedExportTile(
                          file: file,
                          onReshare: isBusy
                              ? null
                              : () async {
                                  final feedback = await ref
                                      .read(exportControllerProvider.notifier)
                                      .reshareSavedFile(file, labels: labels);
                                  if (context.mounted) {
                                    await _handleActionFeedback(
                                      context,
                                      ref,
                                      feedback,
                                    );
                                  }
                                },
                          onDelete: isBusy
                              ? null
                              : () =>
                                    _confirmDeleteSavedFile(context, ref, file),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ExportPreviewCard extends StatelessWidget {
  const _ExportPreviewCard({required this.data, required this.readableRange});

  final ExportReportData data;
  final String readableRange;

  String _money(int minor) {
    return CurrencyFormatter.formatAmount(
      minor,
      currencyCode: data.profile.currencyCode,
      symbol: data.profile.currencySymbol,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final brightness = Theme.of(context).brightness;
    final metrics = data.metrics;
    final profile = data.profile;
    final colorScheme = Theme.of(context).colorScheme;
    final netColor = metrics.netProfitMinor >= 0
        ? AppTheme.profitPositiveColor(brightness)
        : AppTheme.profitNegativeColor(brightness);
    final nonFuelCount = data.expenses.length - data.fuelLogs.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.exportPreviewCounts(
                data.shifts.length,
                data.fuelLogs.length,
                nonFuelCount,
              ),
              key: const Key('export_preview_counts'),
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            if (!data.hasData)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  l10n.exportEmptyPeriod(readableRange),
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              )
            else ...<Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: _PreviewStat(
                      label: l10n.dashboardGrossRevenue,
                      value: _money(metrics.totalGrossRevenueMinor),
                    ),
                  ),
                  Expanded(
                    child: _PreviewStat(
                      label: l10n.dashboardTotalExpenses,
                      value: _money(metrics.totalExpensesMinor),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _PreviewStat(
                label: l10n.dashboardNetProfit,
                value: _money(metrics.netProfitMinor),
                valueColor: netColor,
                large: true,
              ),
              const Divider(height: 22),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _PreviewStat(
                      label: l10n.exportPartyShareLabel(profile.ownerName),
                      value: _money(metrics.ownerShareMinor),
                    ),
                  ),
                  Expanded(
                    child: _PreviewStat(
                      label: l10n.exportPartyShareLabel(profile.driverName),
                      value: _money(metrics.driverShareMinor),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PreviewStat extends StatelessWidget {
  const _PreviewStat({
    required this.label,
    required this.value,
    this.valueColor,
    this.large = false,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final style = large
        ? Theme.of(context).textTheme.headlineSmall
        : Theme.of(context).textTheme.titleMedium;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: style?.copyWith(
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

class _SavedExportTile extends StatelessWidget {
  const _SavedExportTile({
    required this.file,
    required this.onReshare,
    required this.onDelete,
  });

  final SavedExportFile file;
  final VoidCallback? onReshare;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final dateText =
        '${DateHelpers.formatIsoDate(file.modifiedAt)} ${DateHelpers.formatTime24(file.modifiedAt)}';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: colorScheme.primaryContainer,
              foregroundColor: colorScheme.onPrimaryContainer,
              child: const Icon(Icons.description),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    file.fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$dateText · ${file.formattedSize}',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.exportShareReportTooltip,
              onPressed: onReshare,
              icon: const Icon(Icons.share_outlined),
            ),
            IconButton(
              tooltip: l10n.exportDeleteReportTooltip,
              onPressed: onDelete,
              icon: Icon(
                Icons.delete_outline,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
