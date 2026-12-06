import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../expenses/presentation/widgets/quick_expense_sheet.dart';
import '../../expenses/presentation/widgets/quick_fuel_sheet.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../shifts/domain/shift.dart';
import '../../shifts/presentation/widgets/shift_log_sheet.dart';
import '../domain/dashboard_period.dart';
import '../domain/period_metrics.dart';
import 'providers/dashboard_providers.dart';

/// Primary profitability dashboard with active-shift banner and <=15s quick actions.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final snapshotAsync = ref.watch(dashboardMetricsProvider);
    final selectedPeriod = ref.watch(dashboardPeriodProvider);

    return snapshotAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.appTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (Object error, StackTrace stackTrace) => Scaffold(
        appBar: AppBar(title: Text(l10n.appTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(l10n.dashboardLoadError('$error')),
          ),
        ),
      ),
      data: (DashboardSnapshot snapshot) {
        final profile = snapshot.profile;
        final metrics = snapshot.metrics;
        final activeShift = snapshot.activeShift;
        final subtitleParts = <String>[
          profile.name,
          if (profile.plate != null) profile.plate!,
          '${profile.currentOdometerKm} km',
        ];

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(l10n.appTitle),
                Text(
                  subtitleParts.join(' · '),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: <Widget>[
                SegmentedButton<DashboardPeriod>(
                  showSelectedIcon: false,
                  segments: DashboardPeriod.values.map((
                    DashboardPeriod period,
                  ) {
                    return ButtonSegment<DashboardPeriod>(
                      value: period,
                      label: Text(period.localizedLabel(l10n)),
                    );
                  }).toList(),
                  selected: <DashboardPeriod>{selectedPeriod},
                  onSelectionChanged: (Set<DashboardPeriod> next) {
                    if (next.isNotEmpty) {
                      ref
                          .read(dashboardPeriodProvider.notifier)
                          .selectPeriod(next.first);
                    }
                  },
                ),
                const SizedBox(height: 16),
                _ActiveShiftBanner(
                  profile: profile,
                  activeShift: activeShift,
                  now: ref.watch(clockProvider)(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FilledButton.tonalIcon(
                        key: const Key('dashboard_quick_fuel_button'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 54),
                        ),
                        onPressed: () {
                          showQuickFuelSheet(
                            context: context,
                            profile: profile,
                          );
                        },
                        icon: const Icon(Icons.local_gas_station),
                        label: Text(l10n.dashboardQuickFuel),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.tonalIcon(
                        key: const Key('dashboard_quick_expense_button'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(48, 54),
                        ),
                        onPressed: () {
                          showQuickExpenseSheet(
                            context: context,
                            profile: profile,
                          );
                        },
                        icon: const Icon(Icons.receipt_long),
                        label: Text(l10n.dashboardQuickExpense),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _ProfitHeroCard(profile: profile, metrics: metrics),
                const SizedBox(height: 12),
                _SecondaryKpiGrid(profile: profile, metrics: metrics),
                if (snapshot.shiftsInPeriod.isEmpty &&
                    snapshot.expensesInPeriod.isEmpty) ...<Widget>[
                  const SizedBox(height: 16),
                  Card.outlined(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        l10n.dashboardEmptyPeriod(
                          selectedPeriod.localizedLabel(l10n).toLowerCase(),
                        ),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActiveShiftBanner extends StatelessWidget {
  const _ActiveShiftBanner({
    required this.profile,
    required this.activeShift,
    required this.now,
  });

  final VehicleProfile profile;
  final Shift? activeShift;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shift = activeShift;
    final colorScheme = Theme.of(context).colorScheme;

    if (shift != null) {
      final elapsed = now.isAfter(shift.startedAt)
          ? now.difference(shift.startedAt)
          : Duration.zero;
      return Card(
        color: colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.dashboardShiftActive(shift.platform),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.dashboardShiftStartedDetails(
                        DateHelpers.formatTime24(shift.startedAt),
                        DateHelpers.formatDuration(elapsed),
                        shift.startOdometerKm,
                      ),
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: colorScheme.onPrimaryContainer),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              FilledButton(
                key: const Key('dashboard_end_shift_button'),
                onPressed: () {
                  showShiftLogSheet(
                    context: context,
                    profile: profile,
                    activeShift: shift,
                  );
                },
                child: Text(l10n.dashboardEndShift),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.dashboardReadyToDrive,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.dashboardOdometerReading(profile.currentOdometerKm),
                    style: Theme.of(context).textTheme.bodyMedium
                        ?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(48, 40),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      showShiftLogSheet(
                        context: context,
                        profile: profile,
                        startInCompletedMode: true,
                      );
                    },
                    child: Text(l10n.dashboardLogPastShift),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            FilledButton(
              key: const Key('dashboard_start_shift_button'),
              onPressed: () {
                showShiftLogSheet(context: context, profile: profile);
              },
              child: Text(l10n.dashboardStartShift),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfitHeroCard extends StatelessWidget {
  const _ProfitHeroCard({required this.profile, required this.metrics});

  final VehicleProfile profile;
  final PeriodMetrics metrics;

  String _formatMoney(int amountMinor) {
    return CurrencyFormatter.formatAmount(
      amountMinor,
      currencyCode: profile.currencyCode,
      symbol: profile.currencySymbol,
    );
  }

  String _splitRuleLabel(AppLocalizations l10n) {
    final pct = profile.ownerSharePercent.toStringAsFixed(
      profile.ownerShareBps % 100 == 0 ? 0 : 1,
    );
    return switch (profile.splitMode) {
      SplitMode.percentageNet => l10n.splitRuleNetPercent(pct),
      SplitMode.percentageGross => l10n.splitRuleGrossPercent(pct),
      SplitMode.fixedDailyQuota => l10n.splitRuleQuotaShift(
        _formatMoney(profile.fixedDailyQuotaMinor),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final brightness = Theme.of(context).brightness;
    final isPositive = metrics.netProfitMinor >= 0;
    final netColor = isPositive
        ? AppTheme.profitPositiveColor(brightness)
        : AppTheme.profitNegativeColor(brightness);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  l10n.dashboardNetProfit,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                if (metrics.profitMarginPercent != null)
                  Chip(
                    label: Text(
                      l10n.dashboardMarginBadge(
                        metrics.profitMarginPercent!.toStringAsFixed(1),
                      ),
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _formatMoney(metrics.netProfitMinor),
              key: const Key('dashboard_net_profit_value'),
              style: Theme.of(context).textTheme.displaySmall
                  ?.copyWith(color: netColor, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Expanded(
                  child: _SummaryMetricTile(
                    label: l10n.dashboardGrossRevenue,
                    value: _formatMoney(metrics.totalGrossRevenueMinor),
                  ),
                ),
                Expanded(
                  child: _SummaryMetricTile(
                    label: l10n.dashboardTotalExpenses,
                    value: _formatMoney(metrics.totalExpensesMinor),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  l10n.dashboardSettlementBreakdown,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  _splitRuleLabel(l10n),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: _SummaryMetricTile(
                    label: profile.ownerName,
                    value: _formatMoney(metrics.ownerShareMinor),
                  ),
                ),
                Expanded(
                  child: _SummaryMetricTile(
                    label: profile.driverName,
                    value: _formatMoney(metrics.driverShareMinor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryMetricTile extends StatelessWidget {
  const _SummaryMetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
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
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _SecondaryKpiGrid extends StatelessWidget {
  const _SecondaryKpiGrid({required this.profile, required this.metrics});

  final VehicleProfile profile;
  final PeriodMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unit = profile.fuelUnit.sqlValue;
    final netPerKmValue = metrics.netProfitPerKm != null
        ? '${CurrencyFormatter.formatPresentationRate(metrics.netProfitPerKm!, currencyCode: profile.currencyCode, symbol: profile.currencySymbol)}/km'
        : '—';
    final fuelCostValue = CurrencyFormatter.formatAmount(
      metrics.totalFuelCostMinor,
      currencyCode: profile.currencyCode,
      symbol: profile.currencySymbol,
    );
    final efficiencyValue = metrics.kmPerFuelUnit != null
        ? '${metrics.kmPerFuelUnit!.toStringAsFixed(1)} km/$unit'
        : '—';

    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: _CompactKpiCard(
                label: l10n.dashboardDistance,
                value: '${metrics.totalDistanceKm} km',
                icon: Icons.route,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CompactKpiCard(
                label: l10n.dashboardNetPerKm,
                value: netPerKmValue,
                icon: Icons.trending_up,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            Expanded(
              child: _CompactKpiCard(
                label: l10n.dashboardFuelCost,
                value: fuelCostValue,
                icon: Icons.local_gas_station,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CompactKpiCard(
                label: l10n.dashboardAvgKmPerUnit(unit),
                value: efficiencyValue,
                icon: Icons.speed,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CompactKpiCard extends StatelessWidget {
  const _CompactKpiCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card.outlined(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, size: 16, color: colorScheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
