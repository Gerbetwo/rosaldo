import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../settings/presentation/providers/settings_providers.dart';
import '../domain/shift.dart';
import 'providers/shifts_providers.dart';
import 'widgets/shift_log_sheet.dart';

/// Chronological shift log with quick Start, End, Retroactive Add, Edit & Delete.
class ShiftsScreen extends ConsumerWidget {
  const ShiftsScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Shift shift,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.shiftsDeleteDialogTitle),
          content: Text(
            l10n.shiftsDeleteDialogBody(
              shift.platform,
              DateHelpers.formatIsoDate(shift.startedAt),
            ),
          ),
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

    final ok = await ref
        .read(shiftsControllerProvider.notifier)
        .deleteShift(shift.id);
    if (context.mounted && ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.shiftsDeletedSnackbar)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profileAsync = ref.watch(vehicleProfileProvider);
    final shiftsAsync = ref.watch(shiftsStreamProvider);
    final activeShift = ref.watch(activeShiftProvider).value;

    return profileAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.shiftsTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (Object error, StackTrace stackTrace) => Scaffold(
        appBar: AppBar(title: Text(l10n.shiftsTitle)),
        body: Center(child: Text(l10n.shiftsLoadError('$error'))),
      ),
      data: (VehicleProfile profile) {
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.shiftsTitle),
            actions: <Widget>[
              IconButton(
                tooltip: l10n.shiftsLogPastTooltip,
                onPressed: () {
                  showShiftLogSheet(
                    context: context,
                    profile: profile,
                    startInCompletedMode: true,
                  );
                },
                icon: const Icon(Icons.history),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: FilledButton.tonal(
                  onPressed: () {
                    showShiftLogSheet(
                      context: context,
                      profile: profile,
                      activeShift: activeShift,
                    );
                  },
                  child: Text(
                    activeShift != null
                        ? l10n.dashboardEndShift
                        : l10n.shiftsStartShort,
                  ),
                ),
              ),
            ],
          ),
          body: shiftsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (Object error, StackTrace stackTrace) =>
                Center(child: Text(l10n.shiftsLoadError('$error'))),
            data: (List<Shift> shifts) {
              if (shifts.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          Icons.directions_car_outlined,
                          size: 56,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.shiftsEmptyTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.shiftsEmptyBody,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: () {
                            showShiftLogSheet(
                              context: context,
                              profile: profile,
                            );
                          },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(l10n.dashboardStartShift),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          onPressed: () {
                            showShiftLogSheet(
                              context: context,
                              profile: profile,
                              startInCompletedMode: true,
                            );
                          },
                          icon: const Icon(Icons.history),
                          label: Text(l10n.shiftsLogCompletedButton),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: shifts.length,
                itemBuilder: (BuildContext context, int index) {
                  final shift = shifts[index];
                  final showDateHeader =
                      index == 0 ||
                      DateHelpers.formatIsoDate(shifts[index - 1].startedAt) !=
                          DateHelpers.formatIsoDate(shift.startedAt);

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (showDateHeader)
                        Padding(
                          padding: EdgeInsets.only(
                            top: index == 0 ? 4 : 16,
                            bottom: 8,
                          ),
                          child: Text(
                            _dateLabel(shift.startedAt, l10n),
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant,
                                ),
                          ),
                        ),
                      _ShiftListCard(
                        shift: shift,
                        profile: profile,
                        onTap: () {
                          showShiftLogSheet(
                            context: context,
                            profile: profile,
                            activeShift: shift.isOpen ? shift : null,
                            editingShift: shift.isClosed ? shift : null,
                          );
                        },
                        onDelete: () => _confirmDelete(context, ref, shift),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  String _dateLabel(DateTime date, AppLocalizations l10n) {
    final today = DateHelpers.startOfDay(DateTime.now());
    final target = DateHelpers.startOfDay(date);
    if (target == today) {
      return l10n.commonToday;
    }
    if (target == today.subtract(const Duration(days: 1))) {
      return l10n.commonYesterday;
    }
    return DateHelpers.formatIsoDate(date);
  }
}

class _ShiftListCard extends StatelessWidget {
  const _ShiftListCard({
    required this.shift,
    required this.profile,
    required this.onTap,
    required this.onDelete,
  });

  final Shift shift;
  final VehicleProfile profile;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final revenue = CurrencyFormatter.formatAmount(
      shift.totalRevenueMinor,
      currencyCode: profile.currencyCode,
      symbol: profile.currencySymbol,
    );

    final timeWindow = shift.isClosed && shift.endedAt != null
        ? '${DateHelpers.formatTime24(shift.startedAt)} – ${DateHelpers.formatTime24(shift.endedAt!)} · ${DateHelpers.formatDuration(shift.duration)}'
        : l10n.shiftsCardStartedOpen(DateHelpers.formatTime24(shift.startedAt));

    final odoSummary = shift.isClosed && shift.endOdometerKm != null
        ? '${shift.distanceKm} km (${shift.startOdometerKm} → ${shift.endOdometerKm} km)'
        : l10n.shiftsCardStartOdo(shift.startOdometerKm);

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: shift.isOpen
                                ? colorScheme.primaryContainer
                                : colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            shift.isOpen
                                ? l10n.shiftsCardOpenBadge
                                : shift.platform,
                            style: Theme.of(context).textTheme.labelSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: shift.isOpen
                                      ? colorScheme.onPrimaryContainer
                                      : colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                        if (shift.isOpen) ...<Widget>[
                          const SizedBox(width: 8),
                          Text(
                            shift.platform,
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                        if (shift.tripsCount != null) ...<Widget>[
                          const SizedBox(width: 8),
                          Text(
                            l10n.shiftsCardTripsCount(shift.tripsCount!),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      timeWindow,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      odoSummary,
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    shift.isOpen ? l10n.shiftsCardActiveStatus : revenue,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    tooltip: l10n.shiftsDeleteTooltip,
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
