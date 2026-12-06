import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/currency_formatter.dart';
import '../domain/vehicle_profile.dart';
import 'providers/settings_providers.dart';

/// Vehicle profile, currency/unit configuration, and settlement split settings.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _plateController = TextEditingController();
  final TextEditingController _driverNameController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _odometerController = TextEditingController();
  final TextEditingController _currencyCodeController = TextEditingController();
  final TextEditingController _currencySymbolController =
      TextEditingController();
  final TextEditingController _ownerSharePercentController =
      TextEditingController();
  final TextEditingController _quotaController = TextEditingController();

  VehicleProfile? _loadedProfile;
  FuelUnit _fuelUnit = FuelUnit.gal;
  SplitMode _splitMode = SplitMode.percentageNet;

  @override
  void dispose() {
    _nameController.dispose();
    _plateController.dispose();
    _driverNameController.dispose();
    _ownerNameController.dispose();
    _odometerController.dispose();
    _currencyCodeController.dispose();
    _currencySymbolController.dispose();
    _ownerSharePercentController.dispose();
    _quotaController.dispose();
    super.dispose();
  }

  void _populateFromProfile(VehicleProfile profile) {
    if (_loadedProfile == profile) {
      return;
    }
    _loadedProfile = profile;
    _nameController.text = profile.name;
    _plateController.text = profile.plate ?? '';
    _driverNameController.text = profile.driverName;
    _ownerNameController.text = profile.ownerName;
    _odometerController.text = profile.currentOdometerKm.toString();
    _currencyCodeController.text = profile.currencyCode;
    _currencySymbolController.text = profile.currencySymbol;
    _fuelUnit = profile.fuelUnit;
    _splitMode = profile.splitMode;
    _ownerSharePercentController.text = _formatBpsPercent(
      profile.ownerShareBps,
    );
    _quotaController.text = _formatInputAmount(
      profile.fixedDailyQuotaMinor,
      profile.currencyCode,
    );
  }

  String _formatBpsPercent(int bps) {
    final whole = bps ~/ 100;
    final frac = bps % 100;
    if (frac == 0) {
      return '$whole';
    }
    final fracStr = frac
        .toString()
        .padLeft(2, '0')
        .replaceFirst(RegExp(r'0+$'), '');
    return '$whole.$fracStr';
  }

  int? _tryParsePercentToBps(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    final match = RegExp(r'^(\d{1,3})(?:\.(\d+))?$').firstMatch(normalized);
    if (match == null) {
      return null;
    }
    final whole = int.parse(match.group(1)!);
    final rawFrac = (match.group(2) ?? '').padRight(2, '0');
    final frac = int.parse(rawFrac.substring(0, 2));
    final bps = whole * 100 + frac;
    if (bps < 0 || bps > 10000) {
      return null;
    }
    return bps;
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

  Future<void> _save(VehicleProfile current) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final code = _currencyCodeController.text.trim().toUpperCase();
    final odometer = int.tryParse(_odometerController.text.trim()) ?? 0;
    final ownerBps = _splitMode == SplitMode.fixedDailyQuota
        ? current.ownerShareBps
        : (_tryParsePercentToBps(_ownerSharePercentController.text) ??
              current.ownerShareBps);
    final quotaMinor = _splitMode == SplitMode.fixedDailyQuota
        ? (CurrencyFormatter.tryParseInput(
                _quotaController.text,
                currencyCode: code,
              ) ??
              0)
        : current.fixedDailyQuotaMinor;

    final updated = current.copyWith(
      name: _nameController.text.trim(),
      plate: () => _plateController.text.trim().isEmpty
          ? null
          : _plateController.text.trim(),
      driverName: _driverNameController.text.trim(),
      ownerName: _ownerNameController.text.trim(),
      currencyCode: code,
      currencySymbol: _currencySymbolController.text.trim(),
      fuelUnit: _fuelUnit,
      splitMode: _splitMode,
      ownerShareBps: ownerBps,
      fixedDailyQuotaMinor: quotaMinor,
      currentOdometerKm: odometer,
    );

    final ok = await ref
        .read(settingsControllerProvider.notifier)
        .saveProfile(updated);
    if (!mounted) {
      return;
    }
    if (ok) {
      _loadedProfile = null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Vehicle settings saved.')));
    } else {
      final error = ref.read(settingsControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save settings: ${error ?? 'Invalid input'}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(vehicleProfileProvider);
    final saveState = ref.watch(settingsControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: profileAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) =>
            Center(child: Text('Error loading settings: $error')),
        data: (VehicleProfile profile) {
          _populateFromProfile(profile);
          final code = _currencyCodeController.text.trim().isEmpty
              ? profile.currencyCode
              : _currencyCodeController.text.trim().toUpperCase();
          final parsedBps =
              _tryParsePercentToBps(_ownerSharePercentController.text) ??
              profile.ownerShareBps;
          final driverPercent = (10000 - parsedBps) / 100.0;

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: <Widget>[
                Text(
                  'Vehicle Profile',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('settings_vehicle_name_field'),
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Vehicle Name',
                    hintText: 'e.g., Chevrolet Spark GT',
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Vehicle name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        key: const Key('settings_plate_field'),
                        controller: _plateController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'License Plate (optional)',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        key: const Key('settings_odometer_field'),
                        controller: _odometerController,
                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Current Odometer',
                          suffixText: 'km',
                        ),
                        validator: (String? value) {
                          final parsed = int.tryParse(value?.trim() ?? '');
                          if (parsed == null || parsed < 0) {
                            return 'Enter >= 0';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: _driverNameController,
                        decoration: const InputDecoration(
                          labelText: 'Driver Name',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _ownerNameController,
                        decoration: const InputDecoration(
                          labelText: 'Owner Name',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Currency & Units',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: _currencyCodeController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'Currency Code',
                          hintText: 'COP, USD',
                        ),
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _currencySymbolController,
                        decoration: const InputDecoration(
                          labelText: 'Symbol',
                          hintText: r'$',
                        ),
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Required';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Fuel Unit',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<FuelUnit>(
                  segments: FuelUnit.values.map((FuelUnit unit) {
                    return ButtonSegment<FuelUnit>(
                      value: unit,
                      label: Text('${unit.label} (${unit.sqlValue})'),
                    );
                  }).toList(),
                  selected: <FuelUnit>{_fuelUnit},
                  onSelectionChanged: (Set<FuelUnit> next) {
                    if (next.isNotEmpty) {
                      setState(() => _fuelUnit = next.first);
                    }
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Settlement Split Rule',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                SegmentedButton<SplitMode>(
                  showSelectedIcon: false,
                  segments: const <ButtonSegment<SplitMode>>[
                    ButtonSegment<SplitMode>(
                      value: SplitMode.percentageNet,
                      label: Text('% Net'),
                    ),
                    ButtonSegment<SplitMode>(
                      value: SplitMode.percentageGross,
                      label: Text('% Gross'),
                    ),
                    ButtonSegment<SplitMode>(
                      value: SplitMode.fixedDailyQuota,
                      label: Text('Quota'),
                    ),
                  ],
                  selected: <SplitMode>{_splitMode},
                  onSelectionChanged: (Set<SplitMode> next) {
                    if (next.isNotEmpty) {
                      setState(() => _splitMode = next.first);
                    }
                  },
                ),
                const SizedBox(height: 12),
                if (_splitMode == SplitMode.fixedDailyQuota)
                  TextFormField(
                    key: const Key('settings_quota_field'),
                    controller: _quotaController,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: CurrencyFormatter.decimalDigitsFor(code) > 0,
                    ),
                    decoration: InputDecoration(
                      labelText: 'Fixed Daily Quota per Active Shift',
                      prefixText: '${_currencySymbolController.text.trim()} ',
                    ),
                    validator: (String? value) {
                      final parsed = CurrencyFormatter.tryParseInput(
                        value ?? '',
                        currencyCode: code,
                      );
                      if (parsed == null || parsed < 0) {
                        return 'Enter valid quota >= 0';
                      }
                      return null;
                    },
                  )
                else
                  TextFormField(
                    key: const Key('settings_owner_percent_field'),
                    controller: _ownerSharePercentController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                    ],
                    decoration: InputDecoration(
                      labelText: 'Owner Share (%)',
                      suffixText: '%',
                      helperText:
                          'Driver share: ${driverPercent.toStringAsFixed(parsedBps % 100 == 0 ? 0 : 1)}%',
                    ),
                    onChanged: (_) => setState(() {}),
                    validator: (String? value) {
                      final bps = _tryParsePercentToBps(value ?? '');
                      if (bps == null) {
                        return 'Enter percentage between 0 and 100';
                      }
                      return null;
                    },
                  ),
                const SizedBox(height: 24),
                FilledButton(
                  key: const Key('settings_save_button'),
                  onPressed: saveState.isLoading ? null : () => _save(profile),
                  child: saveState.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Save Settings'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
