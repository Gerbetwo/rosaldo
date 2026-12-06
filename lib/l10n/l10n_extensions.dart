import 'package:flutter/widgets.dart';

import '../core/utils/date_helpers.dart';
import '../features/dashboard/domain/dashboard_period.dart';
import '../features/expenses/domain/expense.dart';
import '../features/export/domain/export_date_range.dart';
import '../features/settings/domain/app_preferences.dart';
import '../features/settings/domain/vehicle_profile.dart';
import 'app_localizations.dart';

/// Ergonomic access to [AppLocalizations] from any [BuildContext].
extension BuildContextL10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Localized labels for [DashboardPeriod] tabs.
extension DashboardPeriodL10nX on DashboardPeriod {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      DashboardPeriod.today => l10n.periodToday,
      DashboardPeriod.week => l10n.periodWeek,
      DashboardPeriod.month => l10n.periodMonth,
      DashboardPeriod.all => l10n.periodAll,
    };
  }
}

/// Localized labels for [FuelUnit].
extension FuelUnitL10nX on FuelUnit {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      FuelUnit.gal => l10n.fuelUnitGallons,
      FuelUnit.liter => l10n.fuelUnitLiters,
    };
  }
}

/// Localized labels for [SplitMode].
extension SplitModeL10nX on SplitMode {
  String localizedShortLabel(AppLocalizations l10n) {
    return switch (this) {
      SplitMode.percentageNet => l10n.splitModeNet,
      SplitMode.percentageGross => l10n.splitModeGross,
      SplitMode.fixedDailyQuota => l10n.splitModeQuota,
    };
  }
}

/// Localized labels for [ExpenseCategory].
extension ExpenseCategoryL10nX on ExpenseCategory {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      ExpenseCategory.fuel => l10n.categoryFuel,
      ExpenseCategory.commission => l10n.categoryCommission,
      ExpenseCategory.maintenance => l10n.categoryMaintenance,
      ExpenseCategory.carWash => l10n.categoryCarWash,
      ExpenseCategory.tolls => l10n.categoryTolls,
      ExpenseCategory.parking => l10n.categoryParking,
      ExpenseCategory.fines => l10n.categoryFines,
      ExpenseCategory.insurance => l10n.categoryInsurance,
      ExpenseCategory.other => l10n.categoryOther,
    };
  }
}

/// Localized labels for [ExpensePaidBy].
extension ExpensePaidByL10nX on ExpensePaidBy {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      ExpensePaidBy.carCash => l10n.paidByCarCash,
      ExpensePaidBy.driver => l10n.paidByDriver,
      ExpensePaidBy.owner => l10n.paidByOwner,
    };
  }
}

/// Localized labels for [ExportPreset].
extension ExportPresetL10nX on ExportPreset {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      ExportPreset.thisWeek => l10n.exportPresetThisWeek,
      ExportPreset.lastWeek => l10n.exportPresetLastWeek,
      ExportPreset.thisMonth => l10n.exportPresetThisMonth,
      ExportPreset.lastMonth => l10n.exportPresetLastMonth,
      ExportPreset.today => l10n.exportPresetToday,
      ExportPreset.allTime => l10n.exportPresetAllTime,
      ExportPreset.custom => l10n.exportPresetCustom,
    };
  }
}

/// Localized readable range formatter using [l10n.localeName].
extension ExportDateRangeL10nX on ExportDateRange {
  String formatReadableLocalized(AppLocalizations l10n) {
    return DateHelpers.formatReadableRange(
      start,
      end,
      localeName: l10n.localeName,
      allTimeLabel: l10n.exportPresetAllTime,
    );
  }
}

/// Localized labels for [AppThemePreference].
extension AppThemePreferenceL10nX on AppThemePreference {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      AppThemePreference.system => l10n.settingsThemeSystem,
      AppThemePreference.light => l10n.settingsThemeLight,
      AppThemePreference.dark => l10n.settingsThemeDark,
    };
  }
}

/// Localized labels for [AppLocalePreference].
extension AppLocalePreferenceL10nX on AppLocalePreference {
  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      AppLocalePreference.system => l10n.settingsLanguageSystem,
      AppLocalePreference.en => l10n.settingsLanguageEnglish,
      AppLocalePreference.es => l10n.settingsLanguageSpanish,
    };
  }
}
