import '../../../core/utils/currency_formatter.dart';
import '../../settings/domain/vehicle_profile.dart';
import 'export_report_data.dart';

/// Formats a concise WhatsApp/Email plain-text settlement recap from [ExportReportData].
abstract final class TextSummaryFormatter {
  static String format(ExportReportData data) {
    final profile = data.profile;
    final metrics = data.metrics;
    String money(int amountMinor) => CurrencyFormatter.formatAmount(
      amountMinor,
      currencyCode: profile.currencyCode,
      symbol: profile.currencySymbol,
    );

    final vehicleLabel = profile.plate != null && profile.plate!.isNotEmpty
        ? '${profile.name} (${profile.plate})'
        : profile.name;

    final splitLabel = switch (profile.splitMode) {
      SplitMode.percentageNet =>
        '${_formatPercent(profile.ownerShareBps)} Net Profit',
      SplitMode.percentageGross =>
        '${_formatPercent(profile.ownerShareBps)} Gross Revenue',
      SplitMode.fixedDailyQuota =>
        'Fixed Quota (${money(profile.fixedDailyQuotaMinor)}/shift)',
    };

    final marginSuffix = metrics.profitMarginPercent != null
        ? ' (${metrics.profitMarginPercent!.toStringAsFixed(1)}% margin)'
        : '';

    final paidByParts = data.paidByBreakdown
        .map((PaidByExpenseSummary p) {
          return '${p.paidBy.label}: ${money(p.totalAmountMinor)}';
        })
        .join(' · ');

    final buffer = StringBuffer()
      ..writeln('RodaSaldo Settlement — $vehicleLabel')
      ..writeln('Period: ${data.dateRange.formatReadable()}')
      ..writeln(
        'Shifts: ${data.shifts.length} (${data.closedShiftsCount} closed) · Distance: ${metrics.totalDistanceKm} km',
      )
      ..writeln()
      ..writeln('Gross Revenue: ${money(metrics.totalGrossRevenueMinor)}')
      ..writeln('Fuel Cost: ${money(metrics.totalFuelCostMinor)}')
      ..writeln('Other Expenses: ${money(metrics.totalNonFuelExpensesMinor)}')
      ..writeln('Total Expenses: ${money(metrics.totalExpensesMinor)}')
      ..writeln('Net Profit: ${money(metrics.netProfitMinor)}$marginSuffix')
      ..writeln()
      ..writeln('Split Rule: $splitLabel')
      ..writeln(
        'Owner (${profile.ownerName}): ${money(metrics.ownerShareMinor)}',
      )
      ..writeln(
        'Driver (${profile.driverName}): ${money(metrics.driverShareMinor)}',
      )
      ..writeln()
      ..write('Paid By: $paidByParts');

    return buffer.toString();
  }

  /// Builds a concise subject line for email and native share sheets.
  static String formatSubject(ExportReportData data) {
    final vehicleLabel =
        data.profile.plate != null && data.profile.plate!.isNotEmpty
        ? '${data.profile.name} (${data.profile.plate})'
        : data.profile.name;
    return 'RodaSaldo Report: $vehicleLabel (${data.dateRange.formatReadable()})';
  }

  static String _formatPercent(int bps) {
    final pct = bps / 100.0;
    return '${pct.toStringAsFixed(bps % 100 == 0 ? 0 : 1)}%';
  }
}
