import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../../l10n/l10n_extensions.dart';
import '../../../settings/domain/vehicle_profile.dart';
import '../../domain/expense.dart';
import '../../domain/fuel_math.dart';
import '../providers/expenses_providers.dart';

enum _FuelField { totalCost, quantity, unitPrice }

/// Opens the high-speed Quick Fuel Log bottom sheet.
Future<bool?> showQuickFuelSheet({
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
      return QuickFuelSheet(profile: profile, existingExpense: existingExpense);
    },
  );
}

/// Fast <= 15s fuel refill sheet with 3-way auto-calculation between
/// Total Cost, Quantity (`gal`/`L`), and Price per Unit.
class QuickFuelSheet extends ConsumerStatefulWidget {
  const QuickFuelSheet({
    super.key,
    required this.profile,
    this.existingExpense,
  });

  final VehicleProfile profile;
  final Expense? existingExpense;

  @override
  ConsumerState<QuickFuelSheet> createState() => _QuickFuelSheetState();
}

class _QuickFuelSheetState extends ConsumerState<QuickFuelSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _totalCostController;
  late final TextEditingController _quantityController;
  late final TextEditingController _unitPriceController;
  late final TextEditingController _odometerController;
  late final TextEditingController _stationController;

  final List<_FuelField> _editedOrder = <_FuelField>[];
  _FuelField? _autoComputedField;
  bool _isAutoUpdating = false;
  late bool _isFullTank;
  late ExpensePaidBy _paidBy;
  bool _showOptionalDetails = false;
  bool _isSaving = false;

  bool get _isEditing => widget.existingExpense != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingExpense;
    final code = widget.profile.currencyCode;

    _totalCostController = TextEditingController(
      text: existing != null
          ? _formatInputAmount(existing.amountMinor, code)
          : '',
    );
    _quantityController = TextEditingController(
      text: existing?.fuelQuantityMilliUnits != null
          ? FuelMath.formatMilliUnits(existing!.fuelQuantityMilliUnits!)
          : '',
    );
    _unitPriceController = TextEditingController(
      text: existing?.fuelUnitPriceMinor != null
          ? _formatInputAmount(existing!.fuelUnitPriceMinor!, code)
          : '',
    );
    _odometerController = TextEditingController(
      text:
          (existing?.odometerKm ??
                  (widget.profile.currentOdometerKm > 0
                      ? widget.profile.currentOdometerKm
                      : null))
              ?.toString() ??
          '',
    );
    _stationController = TextEditingController(
      text: existing?.stationOrVendor ?? '',
    );
    _isFullTank = existing?.isFullTank ?? false;
    _paidBy = existing?.paidBy ?? ExpensePaidBy.carCash;
    _showOptionalDetails = existing?.stationOrVendor != null;
  }

  @override
  void dispose() {
    _totalCostController.dispose();
    _quantityController.dispose();
    _unitPriceController.dispose();
    _odometerController.dispose();
    _stationController.dispose();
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

  void _onFieldChanged(_FuelField field) {
    if (_isAutoUpdating) {
      return;
    }

    _editedOrder.remove(field);
    _editedOrder.add(field);
    if (_editedOrder.length > 2) {
      _editedOrder.removeAt(0);
    }

    _recomputeThirdField();
  }

  void _recomputeThirdField() {
    final code = widget.profile.currencyCode;
    final totalCost = CurrencyFormatter.tryParseInput(
      _totalCostController.text,
      currencyCode: code,
    );
    final quantityMilli = FuelMath.tryParseMilliUnits(_quantityController.text);
    final unitPrice = CurrencyFormatter.tryParseInput(
      _unitPriceController.text,
      currencyCode: code,
    );

    final hasTotal = totalCost != null && totalCost > 0;
    final hasQuantity = quantityMilli != null && quantityMilli > 0;
    final hasPrice = unitPrice != null && unitPrice > 0;

    // Determine which field to auto-fill based on the two most recently edited.
    _FuelField? target;
    if (_editedOrder.length >= 2) {
      final pair = _editedOrder.toSet();
      if (!pair.contains(_FuelField.totalCost) && hasQuantity && hasPrice) {
        target = _FuelField.totalCost;
      } else if (!pair.contains(_FuelField.quantity) && hasTotal && hasPrice) {
        target = _FuelField.quantity;
      } else if (!pair.contains(_FuelField.unitPrice) &&
          hasTotal &&
          hasQuantity) {
        target = _FuelField.unitPrice;
      }
    }

    if (target == null) {
      if (!hasTotal && hasQuantity && hasPrice) {
        target = _FuelField.totalCost;
      } else if (!hasQuantity && hasTotal && hasPrice) {
        target = _FuelField.quantity;
      } else if (!hasPrice && hasTotal && hasQuantity) {
        target = _FuelField.unitPrice;
      }
    }

    if (target == null) {
      if (_autoComputedField != null) {
        setState(() => _autoComputedField = null);
      }
      return;
    }

    _isAutoUpdating = true;
    try {
      switch (target) {
        case _FuelField.totalCost:
          final computed = FuelMath.computeTotalCostMinor(
            quantityMilliUnits: quantityMilli,
            unitPriceMinor: unitPrice,
          );
          if (computed != null) {
            _totalCostController.text = _formatInputAmount(computed, code);
          }
        case _FuelField.quantity:
          final computed = FuelMath.computeQuantityMilliUnits(
            totalCostMinor: totalCost,
            unitPriceMinor: unitPrice,
          );
          if (computed != null) {
            _quantityController.text = FuelMath.formatMilliUnits(computed);
          }
        case _FuelField.unitPrice:
          final computed = FuelMath.computeUnitPriceMinor(
            totalCostMinor: totalCost,
            quantityMilliUnits: quantityMilli,
          );
          if (computed != null) {
            _unitPriceController.text = _formatInputAmount(computed, code);
          }
      }
    } finally {
      _isAutoUpdating = false;
    }

    setState(() {
      _autoComputedField = target;
    });
  }

  Future<void> _submit() async {
    if (_isSaving || !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final l10n = context.l10n;
    final code = widget.profile.currencyCode;
    final amountMinor = CurrencyFormatter.tryParseInput(
      _totalCostController.text,
      currencyCode: code,
    );
    final quantityMilli = FuelMath.tryParseMilliUnits(_quantityController.text);
    final unitPriceMinor = CurrencyFormatter.tryParseInput(
      _unitPriceController.text,
      currencyCode: code,
    );
    final odoText = _odometerController.text.trim();
    final odometerKm = odoText.isEmpty ? null : int.tryParse(odoText);

    if (amountMinor == null || amountMinor <= 0) {
      return;
    }

    setState(() => _isSaving = true);
    final controller = ref.read(expensesControllerProvider.notifier);

    bool success;
    if (_isEditing) {
      final updated = widget.existingExpense!.copyWith(
        amountMinor: amountMinor,
        odometerKm: () => odometerKm,
        fuelQuantityMilliUnits: () => quantityMilli,
        fuelUnitPriceMinor: () => unitPriceMinor,
        isFullTank: _isFullTank,
        paidBy: _paidBy,
        stationOrVendor: () => _stationController.text.trim().isEmpty
            ? null
            : _stationController.text.trim(),
      );
      success = await controller.updateExpense(updated);
    } else {
      success = await controller.addFuelExpense(
        vehicleId: widget.profile.id,
        amountMinor: amountMinor,
        odometerKm: odometerKm,
        fuelQuantityMilliUnits: quantityMilli,
        fuelUnitPriceMinor: unitPriceMinor,
        isFullTank: _isFullTank,
        paidBy: _paidBy,
        stationOrVendor: _stationController.text,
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
          content: Text(
            _isEditing
                ? l10n.quickFuelUpdatedSnackbar
                : l10n.quickFuelSavedSnackbar,
          ),
        ),
      );
    } else {
      final error = ref.read(expensesControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.quickFuelSaveErrorSnackbar(
              '${error ?? l10n.commonInvalidInput}',
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unit = widget.profile.fuelUnit.sqlValue;
    final symbol = widget.profile.currencySymbol;
    final code = widget.profile.currencyCode;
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
              _isEditing ? l10n.quickFuelTitleEdit : l10n.quickFuelTitleNew,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const Key('fuel_total_cost_field'),
              controller: _totalCostController,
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
                labelText: l10n.quickFuelTotalCostLabel,
                prefixText: '$symbol ',
                helperText: _autoComputedField == _FuelField.totalCost
                    ? l10n.quickFuelAutoCalcFromQtyPrice
                    : null,
              ),
              onChanged: (_) => _onFieldChanged(_FuelField.totalCost),
              validator: (String? value) {
                final parsed = CurrencyFormatter.tryParseInput(
                  value ?? '',
                  currencyCode: code,
                );
                if (parsed == null || parsed <= 0) {
                  return l10n.quickFuelTotalCostError;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextFormField(
                    key: const Key('fuel_quantity_field'),
                    controller: _quantityController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.quickFuelQuantityLabel(unit),
                      helperText: _autoComputedField == _FuelField.quantity
                          ? l10n.quickFuelAutoCalculated
                          : null,
                    ),
                    onChanged: (_) => _onFieldChanged(_FuelField.quantity),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    key: const Key('fuel_unit_price_field'),
                    controller: _unitPriceController,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: allowDecimalMoney,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(
                        RegExp(allowDecimalMoney ? r'[0-9.,]' : r'[0-9]'),
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.quickFuelUnitPriceLabel(unit),
                      prefixText: '$symbol ',
                      helperText: _autoComputedField == _FuelField.unitPrice
                          ? l10n.quickFuelAutoCalculated
                          : null,
                    ),
                    onChanged: (_) => _onFieldChanged(_FuelField.unitPrice),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              key: const Key('fuel_odometer_field'),
              controller: _odometerController,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: l10n.quickExpenseOdometerLabel,
                suffixText: 'km',
              ),
              validator: (String? value) {
                final trimmed = value?.trim() ?? '';
                if (trimmed.isEmpty) {
                  return null;
                }
                final parsed = int.tryParse(trimmed);
                if (parsed == null || parsed < 0) {
                  return l10n.quickFuelInvalidKmError;
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.expensesFullTankTag),
              subtitle: Text(l10n.quickFuelFullTankSubtitle),
              value: _isFullTank,
              onChanged: (bool value) {
                setState(() => _isFullTank = value);
              },
            ),
            const SizedBox(height: 8),
            Text(
              l10n.quickExpensePaidByLabel,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ExpensePaidBy.values.map((ExpensePaidBy source) {
                return ChoiceChip(
                  label: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(source.localizedLabel(l10n)),
                  ),
                  selected: _paidBy == source,
                  onSelected: (_) => setState(() => _paidBy = source),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            if (_showOptionalDetails) ...<Widget>[
              TextFormField(
                controller: _stationController,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  labelText: l10n.quickFuelStationLabel,
                ),
              ),
              const SizedBox(height: 12),
            ] else
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () {
                    setState(() => _showOptionalDetails = true);
                  },
                  icon: const Icon(Icons.add),
                  label: Text(l10n.quickFuelAddStation),
                ),
              ),
            const SizedBox(height: 12),
            FilledButton(
              key: const Key('fuel_submit_button'),
              onPressed: _isSaving ? null : _submit,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      _isEditing
                          ? l10n.quickFuelSubmitUpdate
                          : l10n.quickFuelSubmitSave,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
