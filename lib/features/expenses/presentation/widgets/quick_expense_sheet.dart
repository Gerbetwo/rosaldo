import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../settings/domain/vehicle_profile.dart';
import '../../domain/expense.dart';
import '../providers/expenses_providers.dart';
import 'expense_category_ui.dart';

/// Opens the high-speed Quick Operating Expense bottom sheet.
Future<bool?> showQuickExpenseSheet({
  required BuildContext context,
  required VehicleProfile profile,
  Expense? existingExpense,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (BuildContext sheetContext) {
      return QuickExpenseSheet(
        profile: profile,
        existingExpense: existingExpense,
      );
    },
  );
}

/// Fast <= 15s operating expense sheet with one-tap category chips.
class QuickExpenseSheet extends ConsumerStatefulWidget {
  const QuickExpenseSheet({
    super.key,
    required this.profile,
    this.existingExpense,
  });

  final VehicleProfile profile;
  final Expense? existingExpense;

  @override
  ConsumerState<QuickExpenseSheet> createState() => _QuickExpenseSheetState();
}

class _QuickExpenseSheetState extends ConsumerState<QuickExpenseSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _odometerController;
  late final TextEditingController _notesController;

  late ExpenseCategory _category;
  late ExpensePaidBy _paidBy;
  bool _isSaving = false;

  bool get _isEditing => widget.existingExpense != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingExpense;
    _category = (existing != null && !existing.category.isFuel)
        ? existing.category
        : ExpenseCategory.commission;
    _paidBy = existing?.paidBy ?? ExpensePaidBy.carCash;
    _amountController = TextEditingController(
      text: existing != null
          ? _formatInputAmount(
              existing.amountMinor,
              widget.profile.currencyCode,
            )
          : '',
    );
    _odometerController = TextEditingController(
      text: existing?.odometerKm?.toString() ?? '',
    );
    _notesController = TextEditingController(text: existing?.notes ?? '');
  }

  @override
  void dispose() {
    _amountController.dispose();
    _odometerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String _formatInputAmount(int minor, String currencyCode) {
    final decimals = CurrencyFormatter.decimalDigitsFor(currencyCode);
    if (decimals == 0) {
      return minor.toString();
    }
    final whole = minor ~/ 100;
    final cents = (minor % 100).toString().padLeft(2, '0');
    return '$whole.$cents';
  }

  Future<void> _submit() async {
    if (_isSaving || !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final amountMinor = CurrencyFormatter.tryParseInput(
      _amountController.text,
      currencyCode: widget.profile.currencyCode,
    );
    if (amountMinor == null || amountMinor <= 0) {
      return;
    }

    final odoText = _odometerController.text.trim();
    final odometerKm = odoText.isEmpty ? null : int.tryParse(odoText);

    setState(() => _isSaving = true);
    final controller = ref.read(expensesControllerProvider.notifier);

    bool success;
    if (_isEditing) {
      final updated = widget.existingExpense!.copyWith(
        category: _category,
        amountMinor: amountMinor,
        odometerKm: () => odometerKm,
        paidBy: _paidBy,
        notes: () => _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );
      success = await controller.updateExpense(updated);
    } else {
      success = await controller.addExpense(
        vehicleId: widget.profile.id,
        category: _category,
        amountMinor: amountMinor,
        odometerKm: odometerKm,
        paidBy: _paidBy,
        notes: _notesController.text,
      );
    }

    if (!mounted) {
      return;
    }
    setState(() => _isSaving = false);

    if (success) {
      Navigator.of(context).pop(true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Expense updated.' : 'Expense saved.'),
        ),
      );
    } else {
      final error = ref.read(expensesControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save expense: ${error ?? 'Invalid input'}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final code = widget.profile.currencyCode;
    final symbol = widget.profile.currencySymbol;
    final allowDecimalMoney = CurrencyFormatter.decimalDigitsFor(code) > 0;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              _isEditing ? 'Edit Expense' : 'Quick Expense',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ExpenseCategory.operatingCategories.map((
                ExpenseCategory category,
              ) {
                return ChoiceChip(
                  avatar: Icon(ExpenseCategoryUi.iconFor(category), size: 18),
                  label: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(category.label),
                  ),
                  selected: _category == category,
                  onSelected: (_) => setState(() => _category = category),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('expense_amount_field'),
              controller: _amountController,
              autofocus: !_isEditing,
              keyboardType: TextInputType.numberWithOptions(
                decimal: allowDecimalMoney,
              ),
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.allow(
                  RegExp(allowDecimalMoney ? r'[0-9.,]' : r'[0-9]'),
                ),
              ],
              style: Theme.of(context).textTheme.headlineSmall,
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixText: '$symbol ',
              ),
              validator: (String? value) {
                final parsed = CurrencyFormatter.tryParseInput(
                  value ?? '',
                  currencyCode: code,
                );
                if (parsed == null || parsed <= 0) {
                  return 'Enter an amount greater than 0';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Text('Paid By', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ExpensePaidBy.values.map((ExpensePaidBy source) {
                return ChoiceChip(
                  label: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(source.label),
                  ),
                  selected: _paidBy == source,
                  onSelected: (_) => setState(() => _paidBy = source),
                );
              }).toList(),
            ),
            if (_category == ExpenseCategory.maintenance) ...<Widget>[
              const SizedBox(height: 12),
              TextFormField(
                controller: _odometerController,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  labelText: 'Odometer (km)',
                  hintText: '${widget.profile.currentOdometerKm}',
                  suffixText: 'km',
                ),
              ),
            ],
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Note / Vendor (optional)',
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('expense_submit_button'),
              onPressed: _isSaving ? null : _submit,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(_isEditing ? 'Update Expense' : 'Save Expense'),
            ),
          ],
        ),
      ),
    );
  }
}
