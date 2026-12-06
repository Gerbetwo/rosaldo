import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../expenses/presentation/providers/expenses_providers.dart';
import '../../export/domain/share_service.dart';
import '../../shifts/presentation/providers/shifts_providers.dart';
import '../domain/app_preferences.dart';
import '../domain/backup_codec.dart';
import '../domain/vehicle_profile.dart';
import 'providers/backup_providers.dart';
import 'providers/settings_providers.dart';

/// Vehicle profile, appearance/language, settlement rules, and offline backup settings.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  /// Matches `version: 1.0.0+1` in `pubspec.yaml`.
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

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

    final l10n = context.l10n;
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
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.settingsSavedSnackbar)));
    } else {
      final error = ref.read(settingsControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.settingsSaveErrorSnackbar(
              '${error ?? l10n.commonInvalidInput}',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _handleCreateBackup() async {
    final l10n = context.l10n;
    final outcome = await ref
        .read(backupControllerProvider.notifier)
        .createAndShareBackup(
          shareSubject: 'RodaSaldo Backup',
          shareText: l10n.settingsDataBackupSection,
        );
    if (!mounted) {
      return;
    }
    if (outcome == null) {
      final error = ref.read(backupControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.settingsBackupFailed('${error ?? l10n.commonInvalidInput}'),
          ),
        ),
      );
      return;
    }

    switch (outcome.shareOutcome) {
      case ShareOutcome.shared:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.settingsBackupCreatedShared(outcome.savedFile.fileName),
            ),
          ),
        );
      case ShareOutcome.dismissed:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.settingsBackupCreatedSaved(outcome.savedFile.fileName),
            ),
          ),
        );
      case ShareOutcome.fallbackSavedOnly:
        await Clipboard.setData(ClipboardData(text: outcome.savedFile.path));
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.settingsBackupSavedAt(outcome.savedFile.path)),
          ),
        );
    }
  }

  Future<void> _handleRestoreBackup() async {
    final l10n = context.l10n;
    final BackupBundle? bundle;
    try {
      bundle = await ref
          .read(backupControllerProvider.notifier)
          .pickAndValidateBackup();
    } on BackupFormatException catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.settingsRestoreFailed(_localizeBackupError(error, l10n)),
          ),
        ),
      );
      return;
    } on Exception catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsRestoreFailed('$error'))),
      );
      return;
    }

    if (bundle == null || !mounted) {
      return;
    }

    final exportedLabel =
        '${DateHelpers.formatIsoDate(bundle.exportedAt)} ${DateHelpers.formatTime24(bundle.exportedAt)}';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.settingsRestorePreviewTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(l10n.settingsRestorePreviewDate(exportedLabel)),
              const SizedBox(height: 4),
              Text(
                l10n.settingsRestorePreviewVehicle(bundle!.primaryVehicleLabel),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.settingsRestorePreviewCounts(
                  bundle.shifts.length,
                  bundle.expenses.length,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.settingsRestorePreviewWarning,
                style: TextStyle(
                  color: Theme.of(dialogContext).colorScheme.error,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              key: const Key('settings_confirm_restore_button'),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.settingsRestoreConfirmButton),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    final ok = await ref
        .read(backupControllerProvider.notifier)
        .restoreBackup(bundle);
    if (!mounted) {
      return;
    }
    if (ok) {
      _loadedProfile = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.settingsRestoreSuccess(
              bundle.shifts.length,
              bundle.expenses.length,
            ),
          ),
        ),
      );
    } else {
      final error = ref.read(backupControllerProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsRestoreFailed('$error'))),
      );
    }
  }

  String _localizeBackupError(
    BackupFormatException error,
    AppLocalizations l10n,
  ) {
    return switch (error.code) {
      BackupValidationErrorCode.invalidJson => l10n.backupErrorInvalidJson,
      BackupValidationErrorCode.unsupportedFormatVersion =>
        l10n.backupErrorUnsupportedVersion,
      BackupValidationErrorCode.wrongAppId => l10n.backupErrorWrongAppId,
      BackupValidationErrorCode.brokenForeignKey => l10n.backupErrorBrokenLinks,
      BackupValidationErrorCode.missingField ||
      BackupValidationErrorCode.invalidFieldType ||
      BackupValidationErrorCode.emptyVehicleProfiles ||
      BackupValidationErrorCode.negativeAmount ||
      BackupValidationErrorCode.nonPositiveExpenseAmount ||
      BackupValidationErrorCode.invalidOdometer ||
      BackupValidationErrorCode.invalidTimestamp ||
      BackupValidationErrorCode.duplicateId => l10n.backupErrorCorruptData,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profileAsync = ref.watch(vehicleProfileProvider);
    final saveState = ref.watch(settingsControllerProvider);
    final prefs =
        ref.watch(appPreferencesProvider).value ??
        AppPreferencesData.defaults();
    final backupState = ref.watch(backupControllerProvider);
    final shiftsCount = ref.watch(shiftsStreamProvider).value?.length ?? 0;
    final expensesCount = ref.watch(expensesStreamProvider).value?.length ?? 0;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: profileAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stackTrace) =>
            Center(child: Text(l10n.settingsLoadError('$error'))),
        data: (VehicleProfile profile) {
          _populateFromProfile(profile);
          final code = _currencyCodeController.text.trim().isEmpty
              ? profile.currencyCode
              : _currencyCodeController.text.trim().toUpperCase();
          final parsedBps =
              _tryParsePercentToBps(_ownerSharePercentController.text) ??
              profile.ownerShareBps;
          final driverPercent = (10000 - parsedBps) / 100.0;
          final lastBackupText = prefs.lastBackupAt != null
              ? '${DateHelpers.formatIsoDate(prefs.lastBackupAt!)} ${DateHelpers.formatTime24(prefs.lastBackupAt!)}'
              : l10n.settingsLastBackupNever;

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: <Widget>[
                Text(
                  l10n.settingsAppPreferencesSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.settingsThemeLabel,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<AppThemePreference>(
                  key: const Key('settings_theme_segmented'),
                  showSelectedIcon: false,
                  segments: AppThemePreference.values.map((
                    AppThemePreference mode,
                  ) {
                    return ButtonSegment<AppThemePreference>(
                      value: mode,
                      label: Text(mode.localizedLabel(l10n)),
                    );
                  }).toList(),
                  selected: <AppThemePreference>{prefs.themeMode},
                  onSelectionChanged: (Set<AppThemePreference> next) {
                    if (next.isNotEmpty) {
                      ref
                          .read(preferencesControllerProvider.notifier)
                          .setThemeMode(next.first);
                    }
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.settingsLanguageLabel,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<AppLocalePreference>(
                  key: const Key('settings_locale_segmented'),
                  showSelectedIcon: false,
                  segments: AppLocalePreference.values.map((
                    AppLocalePreference loc,
                  ) {
                    return ButtonSegment<AppLocalePreference>(
                      value: loc,
                      label: Text(loc.localizedLabel(l10n)),
                    );
                  }).toList(),
                  selected: <AppLocalePreference>{prefs.localeCode},
                  onSelectionChanged: (Set<AppLocalePreference> next) {
                    if (next.isNotEmpty) {
                      ref
                          .read(preferencesControllerProvider.notifier)
                          .setLocaleCode(next.first);
                    }
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.settingsVehicleSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const Key('settings_vehicle_name_field'),
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: l10n.settingsVehicleNameLabel,
                    hintText: l10n.settingsVehicleNameHint,
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.settingsVehicleNameError;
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
                        decoration: InputDecoration(
                          labelText: l10n.settingsPlateLabel,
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
                        decoration: InputDecoration(
                          labelText: l10n.settingsOdometerLabel,
                          suffixText: 'km',
                        ),
                        validator: (String? value) {
                          final parsed = int.tryParse(value?.trim() ?? '');
                          if (parsed == null || parsed < 0) {
                            return l10n.settingsOdometerError;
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
                        decoration: InputDecoration(
                          labelText: l10n.settingsDriverNameLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _ownerNameController,
                        decoration: InputDecoration(
                          labelText: l10n.settingsOwnerNameLabel,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.settingsCurrencyUnitsSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: _currencyCodeController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          labelText: l10n.settingsCurrencyCodeLabel,
                          hintText: l10n.settingsCurrencyCodeHint,
                        ),
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.commonRequired;
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _currencySymbolController,
                        decoration: InputDecoration(
                          labelText: l10n.settingsCurrencySymbolLabel,
                          hintText: r'$',
                        ),
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return l10n.commonRequired;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.settingsFuelUnitLabel,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 8),
                SegmentedButton<FuelUnit>(
                  segments: FuelUnit.values.map((FuelUnit unit) {
                    return ButtonSegment<FuelUnit>(
                      value: unit,
                      label: Text(
                        '${unit.localizedLabel(l10n)} (${unit.sqlValue})',
                      ),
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
                  l10n.settingsSplitSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                SegmentedButton<SplitMode>(
                  showSelectedIcon: false,
                  segments: SplitMode.values.map((SplitMode mode) {
                    return ButtonSegment<SplitMode>(
                      value: mode,
                      label: Text(mode.localizedShortLabel(l10n)),
                    );
                  }).toList(),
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
                      labelText: l10n.settingsQuotaLabel,
                      prefixText: '${_currencySymbolController.text.trim()} ',
                    ),
                    validator: (String? value) {
                      final parsed = CurrencyFormatter.tryParseInput(
                        value ?? '',
                        currencyCode: code,
                      );
                      if (parsed == null || parsed < 0) {
                        return l10n.settingsQuotaError;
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
                      labelText: l10n.settingsOwnerShareLabel,
                      suffixText: '%',
                      helperText: l10n.settingsDriverShareHelper(
                        driverPercent.toStringAsFixed(
                          parsedBps % 100 == 0 ? 0 : 1,
                        ),
                      ),
                    ),
                    onChanged: (_) => setState(() {}),
                    validator: (String? value) {
                      final bps = _tryParsePercentToBps(value ?? '');
                      if (bps == null) {
                        return l10n.settingsPercentRangeError;
                      }
                      return null;
                    },
                  ),
                const SizedBox(height: 20),
                FilledButton(
                  key: const Key('settings_save_button'),
                  onPressed: saveState.isLoading ? null : () => _save(profile),
                  child: saveState.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.settingsSaveButton),
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.settingsDataBackupSection,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Card.outlined(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text(
                              l10n.settingsLastBackupLabel,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                            ),
                            Text(
                              lastBackupText,
                              key: const Key('settings_last_backup_text'),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.settingsLocalRecordsSummary(
                            shiftsCount,
                            expensesCount,
                          ),
                          key: const Key('settings_local_counts_text'),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.tonalIcon(
                          key: const Key('settings_create_backup_button'),
                          onPressed: backupState.isLoading
                              ? null
                              : _handleCreateBackup,
                          icon: const Icon(Icons.backup_outlined),
                          label: Text(l10n.settingsCreateBackupButton),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton.icon(
                          key: const Key('settings_restore_backup_button'),
                          onPressed: backupState.isLoading
                              ? null
                              : _handleRestoreBackup,
                          icon: const Icon(Icons.restore),
                          label: Text(l10n.settingsRestoreBackupButton),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Center(
                  child: Text(
                    l10n.settingsAppVersion(
                      SettingsScreen.appVersion,
                      SettingsScreen.appBuildNumber,
                    ),
                    key: const Key('settings_app_version_text'),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
