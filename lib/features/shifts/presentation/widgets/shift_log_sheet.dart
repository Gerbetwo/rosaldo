import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_helpers.dart';
import '../../../../l10n/l10n_extensions.dart';
import '../../../settings/domain/vehicle_profile.dart';
import '../../domain/shift.dart';
import '../providers/shifts_providers.dart';

enum _ShiftFormMode { start, end, logCompleted, edit }

/// Opens the Start, End, Log Completed, or Edit Shift bottom sheet.
Future<bool?> showShiftLogSheet({
  required BuildContext context,
  required VehicleProfile profile,
  Shift? activeShift,
  Shift? editingShift,
  bool startInCompletedMode = false,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (BuildContext sheetContext) {
      return ShiftLogSheet(
        profile: profile,
        activeShift: activeShift,
        editingShift: editingShift,
        startInCompletedMode: startInCompletedMode,
      );
    },
  );
}

/// Fast <= 15s shift start, close, retroactive entry, and edit sheet.
class ShiftLogSheet extends ConsumerStatefulWidget {
  const ShiftLogSheet({
    super.key,
    required this.profile,
    this.activeShift,
    this.editingShift,
    this.startInCompletedMode = false,
  });

  final VehicleProfile profile;
  final Shift? activeShift;
  final Shift? editingShift;
  final bool startInCompletedMode;

  @override
  ConsumerState<ShiftLogSheet> createState() => _ShiftLogSheetState();
}

class _ShiftLogSheetState extends ConsumerState<ShiftLogSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late _ShiftFormMode _mode;
  late final TextEditingController _startOdoController;
  late final TextEditingController _endOdoController;
  late final TextEditingController _grossController;
  late final TextEditingController _cashController;
  late final TextEditingController _digitalController;
  late final TextEditingController _tipsController;
  late final TextEditingController _tripsController;
  late final TextEditingController _notesController;

  late DateTime _startedAt;
  late DateTime _endedAt;
  late String _platform;
  bool _splitEarnings = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final editing = widget.editingShift;
    final active = widget.activeShift;

    if (editing != null) {
      _mode = _ShiftFormMode.edit;
    } else if (active != null) {
      _mode = _ShiftFormMode.end;
    } else if (widget.startInCompletedMode) {
      _mode = _ShiftFormMode.logCompleted;
    } else {
      _mode = _ShiftFormMode.start;
    }

    final now = DateTime.now();
    final referenceShift = editing ?? active;
    _startedAt =
        referenceShift?.startedAt ?? now.subtract(const Duration(hours: 6));
    _endedAt = referenceShift?.endedAt ?? now;
    _platform = referenceShift?.platform ?? ShiftPlatforms.options.first;

    final defaultStartOdo =
        referenceShift?.startOdometerKm ?? widget.profile.currentOdometerKm;
    _startOdoController = TextEditingController(
      text: defaultStartOdo.toString(),
    );

    final defaultEndOdo =
        editing?.endOdometerKm ??
        (active != null &&
                widget.profile.currentOdometerKm >= active.startOdometerKm
            ? widget.profile.currentOdometerKm
            : null);
    _endOdoController = TextEditingController(
      text: defaultEndOdo?.toString() ?? '',
    );

    final code = widget.profile.currencyCode;
    _grossController = TextEditingController(
      text: editing != null && editing.grossEarningsMinor > 0
          ? _formatInputAmount(editing.grossEarningsMinor, code)
          : '',
    );
    _cashController = TextEditingController(
      text: editing != null && editing.cashEarningsMinor > 0
          ? _formatInputAmount(editing.cashEarningsMinor, code)
          : '',
    );
    _digitalController = TextEditingController(
      text: editing != null && editing.digitalEarningsMinor > 0
          ? _formatInputAmount(editing.digitalEarningsMinor, code)
          : '',
    );
    _tipsController = TextEditingController(
      text: editing != null && editing.tipsMinor > 0
          ? _formatInputAmount(editing.tipsMinor, code)
          : '',
    );
    _tripsController = TextEditingController(
      text: editing?.tripsCount?.toString() ?? '',
    );
    _notesController = TextEditingController(text: referenceShift?.notes ?? '');

    _splitEarnings =
        editing != null &&
        (editing.cashEarningsMinor > 0 ||
            editing.digitalEarningsMinor > 0 ||
            editing.tipsMinor > 0);
  }

  @override
  void dispose() {
    _startOdoController.dispose();
    _endOdoController.dispose();
    _grossController.dispose();
    _cashController.dispose();
    _digitalController.dispose();
    _tipsController.dispose();
    _tripsController.dispose();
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

  void _syncGrossFromSplit() {
    if (!_splitEarnings) {
      return;
    }
    final code = widget.profile.currencyCode;
    final cash =
        CurrencyFormatter.tryParseInput(
          _cashController.text,
          currencyCode: code,
        ) ??
        0;
    final digital =
        CurrencyFormatter.tryParseInput(
          _digitalController.text,
          currencyCode: code,
        ) ??
        0;
    final sum = cash + digital;
    if (sum > 0) {
      _grossController.text = _formatInputAmount(sum, code);
    }
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final initial = isStart ? _startedAt : _endedAt;
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (pickedDate == null || !mounted) {
      return;
    }
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (pickedTime == null || !mounted) {
      return;
    }
    final combined = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
    setState(() {
      if (isStart) {
        _startedAt = combined;
      } else {
        _endedAt = combined;
      }
    });
  }

  Future<void> _submit() async {
    if (_isSaving || !(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final l10n = context.l10n;
    final code = widget.profile.currencyCode;
    final startOdo = int.tryParse(_startOdoController.text.trim()) ?? 0;
    final endOdo = int.tryParse(_endOdoController.text.trim());
    final cashMinor = _splitEarnings
        ? (CurrencyFormatter.tryParseInput(
                _cashController.text,
                currencyCode: code,
              ) ??
              0)
        : 0;
    final digitalMinor = _splitEarnings
        ? (CurrencyFormatter.tryParseInput(
                _digitalController.text,
                currencyCode: code,
              ) ??
              0)
        : 0;
    final tipsMinor = _splitEarnings
        ? (CurrencyFormatter.tryParseInput(
                _tipsController.text,
                currencyCode: code,
              ) ??
              0)
        : 0;
    final grossMinor =
        CurrencyFormatter.tryParseInput(
          _grossController.text,
          currencyCode: code,
        ) ??
        (cashMinor + digitalMinor);
    final trips = int.tryParse(_tripsController.text.trim());

    setState(() => _isSaving = true);
    final controller = ref.read(shiftsControllerProvider.notifier);

    bool success;
    String successMessage;

    switch (_mode) {
      case _ShiftFormMode.start:
        success = await controller.startShift(
          vehicleId: widget.profile.id,
          startOdometerKm: startOdo,
          platform: _platform,
          notes: _notesController.text,
        );
        successMessage = l10n.shiftStartedSnackbar;

      case _ShiftFormMode.end:
        final active = widget.activeShift!;
        success = await controller.closeShift(
          shiftId: active.id,
          endOdometerKm: endOdo!,
          grossEarningsMinor: grossMinor,
          cashEarningsMinor: cashMinor,
          digitalEarningsMinor: digitalMinor,
          tipsMinor: tipsMinor,
          tripsCount: trips,
          platform: _platform,
          notes: _notesController.text,
        );
        successMessage = l10n.shiftClosedSnackbar;

      case _ShiftFormMode.logCompleted:
        success = await controller.logCompletedShift(
          vehicleId: widget.profile.id,
          startedAt: _startedAt,
          endedAt: _endedAt.isBefore(_startedAt) ? _startedAt : _endedAt,
          startOdometerKm: startOdo,
          endOdometerKm: endOdo!,
          grossEarningsMinor: grossMinor,
          cashEarningsMinor: cashMinor,
          digitalEarningsMinor: digitalMinor,
          tipsMinor: tipsMinor,
          tripsCount: trips,
          platform: _platform,
          notes: _notesController.text,
        );
        successMessage = l10n.shiftCompletedLoggedSnackbar;

      case _ShiftFormMode.edit:
        final existing = widget.editingShift!;
        final updated = existing.copyWith(
          startedAt: _startedAt,
          endedAt: () => existing.isClosed ? _endedAt : existing.endedAt,
          startOdometerKm: startOdo,
          endOdometerKm: () => existing.isClosed ? endOdo : null,
          grossEarningsMinor: existing.isClosed ? grossMinor : 0,
          cashEarningsMinor: existing.isClosed ? cashMinor : 0,
          digitalEarningsMinor: existing.isClosed ? digitalMinor : 0,
          tipsMinor: existing.isClosed ? tipsMinor : 0,
          tripsCount: () => existing.isClosed ? trips : null,
          platform: _platform,
          notes: () => _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
        );
        success = await controller.updateShift(updated);
        successMessage = l10n.shiftUpdatedSnackbar;
    }

    if (!mounted) {
      return;
    }
    setState(() => _isSaving = false);

    if (success) {
      Navigator.of(context).pop(true);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(successMessage)));
    } else {
      final error = ref.read(shiftsControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.shiftSaveErrorSnackbar('${error ?? l10n.commonInvalidInput}'),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final code = widget.profile.currencyCode;
    final symbol = widget.profile.currencySymbol;
    final allowDecimalMoney = CurrencyFormatter.decimalDigitsFor(code) > 0;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    final isClosedForm =
        _mode == _ShiftFormMode.end ||
        _mode == _ShiftFormMode.logCompleted ||
        (_mode == _ShiftFormMode.edit && widget.editingShift!.isClosed);

    final title = switch (_mode) {
      _ShiftFormMode.start => l10n.shiftSheetTitleStart,
      _ShiftFormMode.end => l10n.shiftSheetTitleEnd,
      _ShiftFormMode.logCompleted => l10n.shiftSheetTitleLogCompleted,
      _ShiftFormMode.edit => l10n.shiftSheetTitleEdit,
    };

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (_mode == _ShiftFormMode.end &&
                widget.activeShift != null) ...<Widget>[
              const SizedBox(height: 8),
              Card.filled(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    l10n.shiftStartedAtOdoBanner(
                      DateHelpers.formatTime24(widget.activeShift!.startedAt),
                      widget.activeShift!.startOdometerKm,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 14),
            if (_mode != _ShiftFormMode.end) ...<Widget>[
              TextFormField(
                key: const Key('shift_start_odo_field'),
                controller: _startOdoController,
                autofocus: _mode == _ShiftFormMode.start,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  labelText: l10n.shiftStartOdometerLabel,
                  suffixText: 'km',
                ),
                validator: (String? value) {
                  final parsed = int.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed < 0) {
                    return l10n.shiftStartOdometerError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
            ],
            if (_mode == _ShiftFormMode.logCompleted ||
                (_mode == _ShiftFormMode.edit &&
                    widget.editingShift!.isClosed)) ...<Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDateTime(isStart: true),
                      icon: const Icon(Icons.schedule),
                      label: Text(
                        l10n.shiftPickStartLabel(
                          '${DateHelpers.formatIsoDate(_startedAt).substring(5)} ${DateHelpers.formatTime24(_startedAt)}',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _pickDateTime(isStart: false),
                      icon: const Icon(Icons.flag),
                      label: Text(
                        l10n.shiftPickEndLabel(
                          '${DateHelpers.formatIsoDate(_endedAt).substring(5)} ${DateHelpers.formatTime24(_endedAt)}',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            if (isClosedForm) ...<Widget>[
              TextFormField(
                key: const Key('shift_end_odo_field'),
                controller: _endOdoController,
                autofocus: _mode == _ShiftFormMode.end,
                keyboardType: TextInputType.number,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: InputDecoration(
                  labelText: l10n.shiftEndOdometerLabel,
                  suffixText: 'km',
                ),
                validator: (String? value) {
                  final endOdo = int.tryParse(value?.trim() ?? '');
                  final startOdo =
                      int.tryParse(_startOdoController.text.trim()) ??
                      widget.activeShift?.startOdometerKm ??
                      0;
                  if (endOdo == null || endOdo < 0) {
                    return l10n.shiftEndOdometerRequiredError;
                  }
                  if (endOdo < startOdo) {
                    return l10n.shiftEndOdometerRangeError(startOdo);
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('shift_gross_field'),
                controller: _grossController,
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
                  labelText: l10n.shiftGrossEarningsLabel,
                  prefixText: '$symbol ',
                ),
                validator: (String? value) {
                  final trimmed = value?.trim() ?? '';
                  if (trimmed.isEmpty) {
                    return l10n.shiftGrossEarningsRequiredError;
                  }
                  final parsed = CurrencyFormatter.tryParseInput(
                    trimmed,
                    currencyCode: code,
                  );
                  if (parsed == null || parsed < 0) {
                    return l10n.shiftInvalidAmountError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 4),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.shiftSplitCashDigitalTips),
                value: _splitEarnings,
                onChanged: (bool value) {
                  setState(() => _splitEarnings = value);
                },
              ),
              if (_splitEarnings) ...<Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: _cashController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: allowDecimalMoney,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.shiftCashLabel,
                          prefixText: '$symbol ',
                        ),
                        onChanged: (_) => _syncGrossFromSplit(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _digitalController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: allowDecimalMoney,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.shiftDigitalLabel,
                          prefixText: '$symbol ',
                        ),
                        onChanged: (_) => _syncGrossFromSplit(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextFormField(
                        controller: _tipsController,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: allowDecimalMoney,
                        ),
                        decoration: InputDecoration(
                          labelText: l10n.shiftTipsLabel,
                          prefixText: '$symbol ',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: <Widget>[
                  Expanded(
                    child: TextFormField(
                      controller: _tripsController,
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.shiftTripsOptionalLabel,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _notesController,
                      decoration: InputDecoration(
                        labelText: l10n.shiftNotesOptionalLabel,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            Text(
              l10n.shiftPlatformLabel,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ShiftPlatforms.options.map((String platform) {
                return ChoiceChip(
                  label: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Text(platform),
                  ),
                  selected: _platform == platform,
                  onSelected: (_) => setState(() => _platform = platform),
                );
              }).toList(),
            ),
            if (_mode == _ShiftFormMode.start) ...<Widget>[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _mode = _ShiftFormMode.logCompleted;
                    });
                  },
                  icon: const Icon(Icons.history),
                  label: Text(l10n.shiftLogCompletedInstead),
                ),
              ),
            ],
            const SizedBox(height: 12),
            FilledButton(
              key: const Key('shift_submit_button'),
              onPressed: _isSaving ? null : _submit,
              child: _isSaving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(switch (_mode) {
                      _ShiftFormMode.start => l10n.dashboardStartShift,
                      _ShiftFormMode.end => l10n.shiftSubmitClose,
                      _ShiftFormMode.logCompleted =>
                        l10n.shiftSubmitSaveCompleted,
                      _ShiftFormMode.edit => l10n.shiftSubmitUpdate,
                    }),
            ),
          ],
        ),
      ),
    );
  }
}
