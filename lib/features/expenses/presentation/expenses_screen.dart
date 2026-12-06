import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../../settings/presentation/providers/settings_providers.dart';
import '../domain/expense.dart';
import '../domain/fuel_math.dart';
import 'providers/expenses_providers.dart';
import 'widgets/expense_category_ui.dart';
import 'widgets/quick_expense_sheet.dart';
import 'widgets/quick_fuel_sheet.dart';

/// Chronological fuel and operating expense log with category filters.
class ExpensesScreen extends ConsumerWidget {
  const ExpensesScreen({super.key});

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Expense expense,
  ) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.expensesDeleteDialogTitle),
          content: Text(
            l10n.expensesDeleteDialogBody(
              expense.category.localizedLabel(l10n).toLowerCase(),
              DateHelpers.formatIsoDate(expense.occurredAt),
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
        .read(expensesControllerProvider.notifier)
        .deleteExpense(expense.id);
    if (context.mounted && ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.expensesDeletedSnackbar)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profileAsync = ref.watch(vehicleProfileProvider);
    final expensesAsync = ref.watch(filteredExpensesProvider);
    final selectedCategory = ref.watch(expenseCategoryFilterProvider);

    return profileAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTitle)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (Object error, StackTrace stackTrace) => Scaffold(
        appBar: AppBar(title: Text(l10n.expensesTitle)),
        body: Center(child: Text(l10n.expensesLoadError('$error'))),
      ),
      data: (VehicleProfile profile) {
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.expensesTitle),
            actions: <Widget>[
              TextButton.icon(
                onPressed: () {
                  showQuickFuelSheet(context: context, profile: profile);
                },
                icon: const Icon(Icons.local_gas_station),
                label: Text(l10n.expensesPlusFuel),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilledButton.tonal(
                  onPressed: () {
                    showQuickExpenseSheet(context: context, profile: profile);
                  },
                  child: Text(l10n.expensesPlusExpense),
                ),
              ),
            ],
          ),
          body: Column(
            children: <Widget>[
              SizedBox(
                height: 52,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(l10n.commonAll),
                        selected: selectedCategory == null,
                        onSelected: (_) {
                          ref
                              .read(expenseCategoryFilterProvider.notifier)
                              .selectCategory(null);
                        },
                      ),
                    ),
                    ...ExpenseCategory.values.map((ExpenseCategory category) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          avatar: Icon(
                            ExpenseCategoryUi.iconFor(category),
                            size: 16,
                          ),
                          label: Text(category.localizedLabel(l10n)),
                          selected: selectedCategory == category,
                          onSelected: (_) {
                            ref
                                .read(expenseCategoryFilterProvider.notifier)
                                .selectCategory(
                                  selectedCategory == category
                                      ? null
                                      : category,
                                );
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
              Expanded(
                child: expensesAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (Object error, StackTrace stackTrace) =>
                      Center(child: Text(l10n.expensesLoadError('$error'))),
                  data: (List<Expense> expenses) {
                    if (expenses.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(
                                Icons.local_gas_station_outlined,
                                size: 56,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                selectedCategory == null
                                    ? l10n.expensesEmptyAllTitle
                                    : l10n.expensesEmptyCategoryTitle(
                                        selectedCategory
                                            .localizedLabel(l10n)
                                            .toLowerCase(),
                                      ),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                l10n.expensesEmptyBody,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  FilledButton.icon(
                                    onPressed: () {
                                      showQuickFuelSheet(
                                        context: context,
                                        profile: profile,
                                      );
                                    },
                                    icon: const Icon(Icons.local_gas_station),
                                    label: Text(l10n.dashboardQuickFuel),
                                  ),
                                  const SizedBox(width: 12),
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      showQuickExpenseSheet(
                                        context: context,
                                        profile: profile,
                                      );
                                    },
                                    icon: const Icon(Icons.receipt_long),
                                    label: Text(l10n.expensesPlusExpense),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: expenses.length,
                      itemBuilder: (BuildContext context, int index) {
                        final expense = expenses[index];
                        final showDateHeader =
                            index == 0 ||
                            DateHelpers.formatIsoDate(
                                  expenses[index - 1].occurredAt,
                                ) !=
                                DateHelpers.formatIsoDate(expense.occurredAt);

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
                                  _dateLabel(expense.occurredAt, l10n),
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      ),
                                ),
                              ),
                            _ExpenseListCard(
                              expense: expense,
                              profile: profile,
                              onTap: () {
                                if (expense.category.isFuel) {
                                  showQuickFuelSheet(
                                    context: context,
                                    profile: profile,
                                    existingExpense: expense,
                                  );
                                } else {
                                  showQuickExpenseSheet(
                                    context: context,
                                    profile: profile,
                                    existingExpense: expense,
                                  );
                                }
                              },
                              onDelete: () =>
                                  _confirmDelete(context, ref, expense),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ],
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

class _ExpenseListCard extends StatelessWidget {
  const _ExpenseListCard({
    required this.expense,
    required this.profile,
    required this.onTap,
    required this.onDelete,
  });

  final Expense expense;
  final VehicleProfile profile;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final amountText = CurrencyFormatter.formatAmount(
      expense.amountMinor,
      currencyCode: profile.currencyCode,
      symbol: profile.currencySymbol,
    );

    final details = <String>[
      DateHelpers.formatTime24(expense.occurredAt),
      expense.paidBy.localizedLabel(l10n),
      if (expense.category.isFuel && expense.fuelQuantityMilliUnits != null)
        '${FuelMath.formatMilliUnits(expense.fuelQuantityMilliUnits!)} ${profile.fuelUnit.sqlValue}',
      if (expense.isFullTank) l10n.expensesFullTankTag,
      if (expense.odometerKm != null) '${expense.odometerKm} km',
      if (expense.stationOrVendor != null) expense.stationOrVendor!,
      if (expense.notes != null) expense.notes!,
    ];

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
          child: Row(
            children: <Widget>[
              CircleAvatar(
                backgroundColor: colorScheme.secondaryContainer,
                foregroundColor: colorScheme.onSecondaryContainer,
                child: Icon(ExpenseCategoryUi.iconFor(expense.category)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      expense.category.localizedLabel(l10n),
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      details.join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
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
                    amountText,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    tooltip: l10n.expensesDeleteTooltip,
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
