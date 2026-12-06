import '../../../core/utils/currency_formatter.dart';
import '../../settings/domain/vehicle_profile.dart';
import 'export_labels.dart';
import 'export_report_data.dart';

/// Formats a concise WhatsApp/Email plain-text settlement recap from [ExportReportData].
abstract final class TextSummaryFormatter {
  static String format(
    ExportReportData data, {
    ExportReportLabels labels = const ExportReportLabels.english(),
  }) {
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
      SplitMode.percentageNet => labels.splitNetOfProfit(
        _formatPercent(profile.ownerShareBps),
      ),
      SplitMode.percentageGross => labels.splitGrossOfRevenue(
        _formatPercent(profile.ownerShareBps),
      ),
      SplitMode.fixedDailyQuota => labels.splitFixedDailyQuota(
        money(profile.fixedDailyQuotaMinor),
      ),
    };

    final marginSuffix = metrics.profitMarginPercent != null
        ? labels.recapMarginSuffix(
            metrics.profitMarginPercent!.toStringAsFixed(1),
          )
        : '';

    final paidByParts = data.paidByBreakdown
        .map((PaidByExpenseSummary p) {
          return '${labels.paidByLabel(p.paidBy)}: ${money(p.totalAmountMinor)}';
        })
        .join(' · ');

    final buffer = StringBuffer()
      ..writeln(labels.recapHeader(vehicleLabel))
      ..writeln(labels.recapPeriod(labels.formatDateRange(data.dateRange)))
      ..writeln(
        labels.recapShiftsSummary(
          data.shifts.length,
          data.closedShiftsCount,
          metrics.totalDistanceKm,
        ),
      )
      ..writeln()
      ..writeln(
        '${labels.rowTotalGrossRevenue == 'Total Gross Revenue' ? 'Gross Revenue' : labels.rowTotalGrossRevenue}: ${money(metrics.totalGrossRevenueMinor)}',
      )
      ..writeln('${labels.recapFuelCost}: ${money(metrics.totalFuelCostMinor)}')
      ..writeln(
        '${labels.recapOtherExpenses}: ${money(metrics.totalNonFuelExpensesMinor)}',
      )
      ..writeln(
        '${labels.rowTotalExpenses}: ${money(metrics.totalExpensesMinor)}',
      )
      ..writeln(
        '${labels.rowNetProfit}: ${money(metrics.netProfitMinor)}$marginSuffix',
      )
      ..writeln()
      ..writeln(labels.recapSplitRule(splitLabel))
      ..writeln(
        labels.recapOwnerLine(
          profile.ownerName,
          money(metrics.ownerShareMinor),
        ),
      )
      ..writeln(
        labels.recapDriverLine(
          profile.driverName,
          money(metrics.driverShareMinor),
        ),
      )
      ..writeln()
      ..write(labels.recapPaidByLine(paidByParts));

    return buffer.toString();
  }

  /// Builds a concise subject line for email and native share sheets.
  static String formatSubject(
    ExportReportData data, {
    ExportReportLabels labels = const ExportReportLabels.english(),
  }) {
    final vehicleLabel =
        data.profile.plate != null && data.profile.plate!.isNotEmpty
        ? '${data.profile.name} (${data.profile.plate})'
        : data.profile.name;
    return labels.recapSubject(
      vehicleLabel,
      labels.formatDateRange(data.dateRange),
    );
  }

  static String _formatPercent(int bps) {
    final pct = bps / 100.0;
    return '${pct.toStringAsFixed(bps % 100 == 0 ? 0 : 1)}%';
  }
}
