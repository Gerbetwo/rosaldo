import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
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
    final snapshotAsync = ref.watch(dashboardMetricsProvider);
    final selectedPeriod = ref.watch(dashboardPeriodProvider);

    return snapshotAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('RodaSaldo')),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (Object error, StackTrace stackTrace) => Scaffold(
        appBar: AppBar(title: const Text('RodaSaldo')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Error loading dashboard: $error'),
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
                const Text('RodaSaldo'),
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
                      label: Text(period.label),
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
                        label: const Text('+ Log Fuel'),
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
                        label: const Text('+ Log Expense'),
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
                        'No shifts or expenses logged for ${selectedPeriod.label.toLowerCase()} yet. Start a shift or log a fuel refill above.',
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
                      'Shift Active · ${shift.platform}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Started ${DateHelpers.formatTime24(shift.startedAt)} · ${DateHelpers.formatDuration(elapsed)} · ${shift.startOdometerKm} km',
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
                child: const Text('End Shift'),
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
                    'Ready to Drive',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Odometer: ${profile.currentOdometerKm} km',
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
                    child: const Text('Log Past Shift'),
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
              child: const Text('Start Shift'),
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

  String _splitRuleLabel() {
    return switch (profile.splitMode) {
      SplitMode.percentageNet =>
        '${profile.ownerSharePercent.toStringAsFixed(profile.ownerShareBps % 100 == 0 ? 0 : 1)}% Net',
      SplitMode.percentageGross =>
        '${profile.ownerSharePercent.toStringAsFixed(profile.ownerShareBps % 100 == 0 ? 0 : 1)}% Gross',
      SplitMode.fixedDailyQuota =>
        'Quota ${_formatMoney(profile.fixedDailyQuotaMinor)}/shift',
    };
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = metrics.netProfitMinor >= 0;
    final netColor = isPositive
        ? AppTheme.profitPositive
        : AppTheme.profitNegative;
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
                  'Net Profit',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                if (metrics.profitMarginPercent != null)
                  Chip(
                    label: Text(
                      '${metrics.profitMarginPercent!.toStringAsFixed(1)}% margin',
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
                    label: 'Gross Revenue',
                    value: _formatMoney(metrics.totalGrossRevenueMinor),
                  ),
                ),
                Expanded(
                  child: _SummaryMetricTile(
                    label: 'Total Expenses',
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
                  'Settlement Breakdown',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Text(
                  _splitRuleLabel(),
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
                label: 'Distance',
                value: '${metrics.totalDistanceKm} km',
                icon: Icons.route,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CompactKpiCard(
                label: 'Net / km',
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
                label: 'Fuel Cost',
                value: fuelCostValue,
                icon: Icons.local_gas_station,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _CompactKpiCard(
                label: 'Avg km / $unit',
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
