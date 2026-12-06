// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RodaSaldo';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navShifts => 'Shifts';

  @override
  String get navExpenses => 'Expenses';

  @override
  String get navExport => 'Export';

  @override
  String get navSettings => 'Settings';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClose => 'Close';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get commonNotAvailable => 'N/A';

  @override
  String get commonToday => 'Today';

  @override
  String get commonYesterday => 'Yesterday';

  @override
  String get commonAll => 'All';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonInvalidInput => 'Invalid input';

  @override
  String get fuelUnitGallons => 'Gallons';

  @override
  String get fuelUnitLiters => 'Liters';

  @override
  String get splitModeNet => '% Net';

  @override
  String get splitModeGross => '% Gross';

  @override
  String get splitModeQuota => 'Quota';

  @override
  String splitRuleNetPercent(String percent) {
    return '$percent% Net';
  }

  @override
  String splitRuleGrossPercent(String percent) {
    return '$percent% Gross';
  }

  @override
  String splitRuleQuotaShift(String amount) {
    return 'Quota $amount/shift';
  }

  @override
  String splitRuleNetOfProfit(String percent) {
    return '$percent of Net Profit';
  }

  @override
  String splitRuleGrossOfRevenue(String percent) {
    return '$percent of Gross Revenue';
  }

  @override
  String splitRuleFixedDailyQuota(String amount) {
    return 'Fixed Daily Quota ($amount/shift)';
  }

  @override
  String get periodToday => 'Today';

  @override
  String get periodWeek => 'Week';

  @override
  String get periodMonth => 'Month';

  @override
  String get periodAll => 'All';

  @override
  String get categoryFuel => 'Fuel';

  @override
  String get categoryCommission => 'Commission';

  @override
  String get categoryMaintenance => 'Maintenance';

  @override
  String get categoryCarWash => 'Car Wash';

  @override
  String get categoryTolls => 'Tolls';

  @override
  String get categoryParking => 'Parking';

  @override
  String get categoryFines => 'Fines';

  @override
  String get categoryInsurance => 'Insurance';

  @override
  String get categoryOther => 'Other';

  @override
  String get paidByCarCash => 'Car Cash';

  @override
  String get paidByDriver => 'Driver';

  @override
  String get paidByOwner => 'Owner';

  @override
  String dashboardLoadError(String error) {
    return 'Error loading dashboard: $error';
  }

  @override
  String get dashboardQuickFuel => '+ Log Fuel';

  @override
  String get dashboardQuickExpense => '+ Log Expense';

  @override
  String dashboardEmptyPeriod(String periodLabel) {
    return 'No shifts or expenses logged for $periodLabel yet. Start a shift or log a fuel refill above.';
  }

  @override
  String dashboardShiftActive(String platform) {
    return 'Shift Active · $platform';
  }

  @override
  String dashboardShiftStartedDetails(
    String time,
    String duration,
    int odometer,
  ) {
    return 'Started $time · $duration · $odometer km';
  }

  @override
  String get dashboardEndShift => 'End Shift';

  @override
  String get dashboardReadyToDrive => 'Ready to Drive';

  @override
  String dashboardOdometerReading(int odometer) {
    return 'Odometer: $odometer km';
  }

  @override
  String get dashboardLogPastShift => 'Log Past Shift';

  @override
  String get dashboardStartShift => 'Start Shift';

  @override
  String get dashboardNetProfit => 'Net Profit';

  @override
  String dashboardMarginBadge(String margin) {
    return '$margin% margin';
  }

  @override
  String get dashboardGrossRevenue => 'Gross Revenue';

  @override
  String get dashboardTotalExpenses => 'Total Expenses';

  @override
  String get dashboardSettlementBreakdown => 'Settlement Breakdown';

  @override
  String get dashboardDistance => 'Distance';

  @override
  String get dashboardNetPerKm => 'Net / km';

  @override
  String get dashboardFuelCost => 'Fuel Cost';

  @override
  String dashboardAvgKmPerUnit(String unit) {
    return 'Avg km / $unit';
  }

  @override
  String get shiftsTitle => 'Shifts';

  @override
  String shiftsLoadError(String error) {
    return 'Error loading shifts: $error';
  }

  @override
  String get shiftsDeleteDialogTitle => 'Delete Shift?';

  @override
  String shiftsDeleteDialogBody(String platform, String date) {
    return 'Remove the $platform shift from $date? Linked expenses will remain unlinked.';
  }

  @override
  String get shiftsDeletedSnackbar => 'Shift deleted.';

  @override
  String get shiftsLogPastTooltip => 'Log Past Shift';

  @override
  String get shiftsStartShort => '+ Start';

  @override
  String get shiftsEmptyTitle => 'No work shifts logged yet';

  @override
  String get shiftsEmptyBody =>
      'Start your shift when you hit the road or log a completed shift in seconds.';

  @override
  String get shiftsLogCompletedButton => 'Log Completed Shift';

  @override
  String shiftsCardStartedOpen(String time) {
    return 'Started $time · Open';
  }

  @override
  String get shiftsCardOpenBadge => 'OPEN';

  @override
  String shiftsCardTripsCount(int count) {
    return '$count trips';
  }

  @override
  String shiftsCardStartOdo(int odometer) {
    return 'Start odo: $odometer km';
  }

  @override
  String get shiftsCardActiveStatus => 'Active';

  @override
  String get shiftsDeleteTooltip => 'Delete Shift';

  @override
  String get shiftStartedSnackbar => 'Shift started.';

  @override
  String get shiftClosedSnackbar => 'Shift closed and saved.';

  @override
  String get shiftCompletedLoggedSnackbar => 'Completed shift logged.';

  @override
  String get shiftUpdatedSnackbar => 'Shift updated.';

  @override
  String shiftSaveErrorSnackbar(String error) {
    return 'Could not save shift: $error';
  }

  @override
  String get shiftSheetTitleStart => 'Start Work Shift';

  @override
  String get shiftSheetTitleEnd => 'End Work Shift';

  @override
  String get shiftSheetTitleLogCompleted => 'Log Completed Shift';

  @override
  String get shiftSheetTitleEdit => 'Edit Shift';

  @override
  String shiftStartedAtOdoBanner(String time, int odometer) {
    return 'Started at $time · Start Odo: $odometer km';
  }

  @override
  String get shiftStartOdometerLabel => 'Start Odometer (km)';

  @override
  String get shiftStartOdometerError => 'Enter valid starting odometer';

  @override
  String shiftPickStartLabel(String dateTime) {
    return 'Start $dateTime';
  }

  @override
  String shiftPickEndLabel(String dateTime) {
    return 'End $dateTime';
  }

  @override
  String get shiftEndOdometerLabel => 'End Odometer (km)';

  @override
  String get shiftEndOdometerRequiredError => 'Enter ending odometer';

  @override
  String shiftEndOdometerRangeError(int startOdometer) {
    return 'Must be >= start odometer ($startOdometer km)';
  }

  @override
  String get shiftGrossEarningsLabel => 'Gross Earnings';

  @override
  String get shiftGrossEarningsRequiredError =>
      'Enter gross earnings (0 if none)';

  @override
  String get shiftInvalidAmountError => 'Enter valid amount';

  @override
  String get shiftSplitCashDigitalTips => 'Split Cash / Digital & Tips';

  @override
  String get shiftCashLabel => 'Cash';

  @override
  String get shiftDigitalLabel => 'Digital';

  @override
  String get shiftTipsLabel => 'Tips';

  @override
  String get shiftTripsOptionalLabel => 'Trips (optional)';

  @override
  String get shiftNotesOptionalLabel => 'Notes (optional)';

  @override
  String get shiftPlatformLabel => 'Platform';

  @override
  String get shiftLogCompletedInstead => 'Log Completed Shift Instead';

  @override
  String get shiftSubmitClose => 'Close Shift';

  @override
  String get shiftSubmitSaveCompleted => 'Save Completed Shift';

  @override
  String get shiftSubmitUpdate => 'Update Shift';

  @override
  String get expensesTitle => 'Expenses & Fuel';

  @override
  String expensesLoadError(String error) {
    return 'Error loading expenses: $error';
  }

  @override
  String get expensesDeleteDialogTitle => 'Delete Expense?';

  @override
  String expensesDeleteDialogBody(String category, String date) {
    return 'Remove this $category entry from $date?';
  }

  @override
  String get expensesDeletedSnackbar => 'Expense deleted.';

  @override
  String get expensesPlusFuel => '+ Fuel';

  @override
  String get expensesPlusExpense => '+ Expense';

  @override
  String get expensesEmptyAllTitle => 'No expenses logged yet';

  @override
  String expensesEmptyCategoryTitle(String category) {
    return 'No $category expenses';
  }

  @override
  String get expensesEmptyBody =>
      'Log fuel stops, commissions, car washes, and maintenance in seconds.';

  @override
  String get expensesFullTankTag => 'Full Tank';

  @override
  String get expensesDeleteTooltip => 'Delete Expense';

  @override
  String get quickExpenseUpdatedSnackbar => 'Expense updated.';

  @override
  String get quickExpenseSavedSnackbar => 'Expense saved.';

  @override
  String quickExpenseSaveErrorSnackbar(String error) {
    return 'Could not save expense: $error';
  }

  @override
  String get quickExpenseTitleEdit => 'Edit Expense';

  @override
  String get quickExpenseTitleNew => 'Quick Expense';

  @override
  String get quickExpenseAmountLabel => 'Amount';

  @override
  String get quickExpenseAmountError => 'Enter an amount greater than 0';

  @override
  String get quickExpensePaidByLabel => 'Paid By';

  @override
  String get quickExpenseOdometerLabel => 'Odometer (km)';

  @override
  String get quickExpenseNotesVendorLabel => 'Note / Vendor (optional)';

  @override
  String get quickExpenseSubmitUpdate => 'Update Expense';

  @override
  String get quickExpenseSubmitSave => 'Save Expense';

  @override
  String get quickFuelUpdatedSnackbar => 'Fuel log updated.';

  @override
  String get quickFuelSavedSnackbar => 'Fuel refill saved.';

  @override
  String quickFuelSaveErrorSnackbar(String error) {
    return 'Could not save fuel log: $error';
  }

  @override
  String get quickFuelTitleEdit => 'Edit Fuel Refill';

  @override
  String get quickFuelTitleNew => 'Quick Fuel Refill';

  @override
  String get quickFuelTotalCostLabel => 'Total Cost';

  @override
  String get quickFuelAutoCalcFromQtyPrice =>
      'Auto-calculated from quantity & unit price';

  @override
  String get quickFuelTotalCostError => 'Enter a fuel cost greater than 0';

  @override
  String quickFuelQuantityLabel(String unit) {
    return 'Quantity ($unit)';
  }

  @override
  String get quickFuelAutoCalculated => 'Auto-calculated';

  @override
  String quickFuelUnitPriceLabel(String unit) {
    return 'Price / $unit';
  }

  @override
  String get quickFuelInvalidKmError => 'Enter valid km';

  @override
  String get quickFuelFullTankSubtitle =>
      'Improves tank-to-tank fuel efficiency accuracy';

  @override
  String get quickFuelStationLabel => 'Gas Station (optional)';

  @override
  String get quickFuelAddStation => 'Add station name';

  @override
  String get quickFuelSubmitUpdate => 'Update Fuel Log';

  @override
  String get quickFuelSubmitSave => 'Save Fuel';

  @override
  String get exportPresetThisWeek => 'This Week';

  @override
  String get exportPresetLastWeek => 'Last Week';

  @override
  String get exportPresetThisMonth => 'This Month';

  @override
  String get exportPresetLastMonth => 'Last Month';

  @override
  String get exportPresetToday => 'Today';

  @override
  String get exportPresetAllTime => 'All Time';

  @override
  String get exportPresetCustom => 'Custom';

  @override
  String get exportTitle => 'Export & Share';

  @override
  String exportLoadError(String error) {
    return 'Error preparing export: $error';
  }

  @override
  String exportFailedSnackbar(String error) {
    return 'Export failed: $error';
  }

  @override
  String get exportRecapCopiedSnackbar =>
      'Settlement recap copied to clipboard.';

  @override
  String get exportDeleteDialogTitle => 'Delete Export File?';

  @override
  String exportDeleteDialogBody(String fileName) {
    return 'Remove \"$fileName\" from local storage?';
  }

  @override
  String exportDeletedSnackbar(String fileName) {
    return 'Deleted $fileName.';
  }

  @override
  String get exportGeneratingButton => 'Generating Workbook...';

  @override
  String get exportExcelShareButton => 'Export & Share Excel (.xlsx)';

  @override
  String get exportShareTextButton => 'Share Text Recap';

  @override
  String get exportCopyRecapButton => 'Copy Recap';

  @override
  String get exportRecentTitle => 'Recent Exports';

  @override
  String exportRecentLoadError(String error) {
    return 'Could not read saved exports: $error';
  }

  @override
  String get exportRecentEmpty => 'No exported .xlsx files saved yet.';

  @override
  String exportPreviewCounts(int shifts, int fuelLogs, int expenses) {
    return '$shifts Shifts · $fuelLogs Fuel Logs · $expenses Expenses';
  }

  @override
  String exportEmptyPeriod(String range) {
    return 'No shifts or expenses found for $range. Choose another date range or log records first.';
  }

  @override
  String exportPartyShareLabel(String name) {
    return '$name Share';
  }

  @override
  String get exportShareReportTooltip => 'Share Report';

  @override
  String get exportDeleteReportTooltip => 'Delete Report';

  @override
  String exportFeedbackShared(String fileName) {
    return 'Shared $fileName';
  }

  @override
  String exportFeedbackSaved(String fileName) {
    return 'Saved $fileName';
  }

  @override
  String exportFeedbackSavedAt(String path) {
    return 'Saved Excel report at $path';
  }

  @override
  String exportFeedbackShareClosed(String fileName) {
    return 'Share closed ($fileName)';
  }

  @override
  String exportFeedbackReportSavedAt(String path) {
    return 'Report saved at $path';
  }

  @override
  String get exportFeedbackTextShared => 'Text recap shared.';

  @override
  String get exportFeedbackShareCancelled => 'Share cancelled.';

  @override
  String get exportFeedbackShareUnavailableCopied =>
      'Share unavailable; settlement recap copied to clipboard.';

  @override
  String recapHeader(String vehicle) {
    return 'RodaSaldo Settlement — $vehicle';
  }

  @override
  String recapPeriod(String period) {
    return 'Period: $period';
  }

  @override
  String recapShiftsSummary(int total, int closed, int distance) {
    return 'Shifts: $total ($closed closed) · Distance: $distance km';
  }

  @override
  String recapMarginSuffix(String margin) {
    return ' ($margin% margin)';
  }

  @override
  String get recapFuelCost => 'Fuel Cost';

  @override
  String get recapOtherExpenses => 'Other Expenses';

  @override
  String recapSplitRule(String rule) {
    return 'Split Rule: $rule';
  }

  @override
  String recapOwnerLine(String owner, String amount) {
    return 'Owner ($owner): $amount';
  }

  @override
  String recapDriverLine(String driver, String amount) {
    return 'Driver ($driver): $amount';
  }

  @override
  String recapPaidByLine(String breakdown) {
    return 'Paid By: $breakdown';
  }

  @override
  String recapSubject(String vehicle, String period) {
    return 'RodaSaldo Report: $vehicle ($period)';
  }

  @override
  String recapShareFileSubject(String fileName) {
    return 'RodaSaldo Report: $fileName';
  }

  @override
  String recapShareFileText(String fileName) {
    return 'RodaSaldo Excel Report ($fileName)';
  }

  @override
  String get excelSheetSummary => 'Summary';

  @override
  String get excelSheetShifts => 'Shifts';

  @override
  String get excelSheetFuelLog => 'Fuel Log';

  @override
  String get excelSheetAllExpenses => 'All Expenses';

  @override
  String get excelBannerTitle =>
      'RodaSaldo — Financial & Accountability Report';

  @override
  String get excelMetaVehicle => 'Vehicle';

  @override
  String get excelMetaPlate => 'Plate';

  @override
  String get excelMetaDriver => 'Driver';

  @override
  String get excelMetaOwner => 'Owner';

  @override
  String get excelMetaPeriod => 'Report Period';

  @override
  String get excelMetaGeneratedAt => 'Generated At';

  @override
  String get excelMetaCurrency => 'Currency';

  @override
  String get excelMetaFuelUnit => 'Fuel Unit';

  @override
  String get excelMetaSplitRule => 'Split Rule';

  @override
  String get excelSecProfitability => 'Profitability & Settlement';

  @override
  String get excelColMetric => 'Metric';

  @override
  String get excelColValue => 'Value';

  @override
  String get excelRowGrossFares => 'Gross Fares';

  @override
  String get excelRowTips => 'Tips';

  @override
  String get excelRowTotalGrossRevenue => 'Total Gross Revenue';

  @override
  String get excelRowCashEarnings => 'Cash Earnings';

  @override
  String get excelRowDigitalEarnings => 'Digital Earnings';

  @override
  String get excelRowFuelCost => 'Fuel Cost';

  @override
  String get excelRowNonFuelExpenses => 'Non-Fuel Expenses';

  @override
  String get excelRowTotalExpenses => 'Total Expenses';

  @override
  String get excelRowNetProfit => 'Net Profit';

  @override
  String get excelRowProfitMargin => 'Profit Margin (%)';

  @override
  String excelRowOwnerShare(String owner) {
    return 'Owner Share ($owner)';
  }

  @override
  String excelRowDriverShare(String driver) {
    return 'Driver Share ($driver)';
  }

  @override
  String get excelSecOperationalKpis => 'Operational KPIs';

  @override
  String get excelColKpi => 'KPI';

  @override
  String get excelRowClosedShifts => 'Closed Shifts';

  @override
  String get excelRowOpenShifts => 'Open Shifts';

  @override
  String get excelRowTotalTrips => 'Total Trips';

  @override
  String get excelRowTotalDistanceKm => 'Total Distance (km)';

  @override
  String get excelRowTotalHoursWorked => 'Total Hours Worked';

  @override
  String get excelRowRevenuePerKm => 'Revenue / km';

  @override
  String get excelRowCostPerKm => 'Cost / km';

  @override
  String get excelRowNetProfitPerKm => 'Net Profit / km';

  @override
  String get excelRowNetProfitPerHr => 'Net Profit / hr';

  @override
  String excelRowAvgFuelEfficiency(String unit) {
    return 'Avg Fuel Efficiency (km/$unit)';
  }

  @override
  String get excelSecExpensesByCategory => 'Expenses by Category';

  @override
  String get excelColCategory => 'Category';

  @override
  String get excelColEntriesCount => 'Entries Count';

  @override
  String get excelColTotalAmount => 'Total Amount';

  @override
  String get excelColPercentTotal => '% of Total Expenses';

  @override
  String get excelEmptyExpenses => 'No expenses recorded in selected period';

  @override
  String get excelSecExpensesByPayer => 'Expenses by Payer (Paid By)';

  @override
  String get excelColPaidBy => 'Paid By';

  @override
  String get excelEmptyShifts => 'No shifts recorded in selected period';

  @override
  String get excelEmptyFuel => 'No fuel logs recorded in selected period';

  @override
  String get excelTotalRow => 'TOTAL';

  @override
  String get excelTotalAvgRow => 'TOTAL / AVG';

  @override
  String get excelColDate => 'Date';

  @override
  String get excelColStartTime => 'Start Time';

  @override
  String get excelColEndTime => 'End Time';

  @override
  String get excelColDurationHours => 'Duration (h)';

  @override
  String get excelColStatus => 'Status';

  @override
  String get excelColPlatform => 'Platform';

  @override
  String get excelColStartOdometer => 'Start Odometer (km)';

  @override
  String get excelColEndOdometer => 'End Odometer (km)';

  @override
  String get excelColDistanceKm => 'Distance (km)';

  @override
  String get excelColTrips => 'Trips';

  @override
  String get excelColGrossFares => 'Gross Fares';

  @override
  String get excelColCash => 'Cash';

  @override
  String get excelColDigital => 'Digital';

  @override
  String get excelColTips => 'Tips';

  @override
  String get excelColTotalRevenue => 'Total Revenue';

  @override
  String get excelColLinkedExpenses => 'Linked Expenses';

  @override
  String get excelColShiftNet => 'Shift Net';

  @override
  String get excelColNotes => 'Notes';

  @override
  String get excelStatusOpen => 'Open';

  @override
  String get excelStatusClosed => 'Closed';

  @override
  String get excelColDateTime => 'Date & Time';

  @override
  String get excelColOdometerKm => 'Odometer (km)';

  @override
  String get excelColDistanceSincePrev => 'Distance Since Prev (km)';

  @override
  String excelColQuantity(String unit) {
    return 'Quantity ($unit)';
  }

  @override
  String get excelColUnitPrice => 'Unit Price';

  @override
  String get excelColTotalCost => 'Total Cost';

  @override
  String get excelColFullTank => 'Full Tank';

  @override
  String excelColEfficiency(String unit) {
    return 'Efficiency (km/$unit)';
  }

  @override
  String get excelColStationVendor => 'Station / Vendor';

  @override
  String get excelColAmount => 'Amount';

  @override
  String get excelColLinkedShiftDate => 'Linked Shift Date';

  @override
  String get excelColVendorStation => 'Vendor / Station';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsSavedSnackbar => 'Vehicle settings saved.';

  @override
  String settingsSaveErrorSnackbar(String error) {
    return 'Could not save settings: $error';
  }

  @override
  String settingsLoadError(String error) {
    return 'Error loading settings: $error';
  }

  @override
  String get settingsVehicleSection => 'Vehicle Profile';

  @override
  String get settingsVehicleNameLabel => 'Vehicle Name';

  @override
  String get settingsVehicleNameHint => 'e.g., Chevrolet Spark GT';

  @override
  String get settingsVehicleNameError => 'Vehicle name is required';

  @override
  String get settingsPlateLabel => 'License Plate (optional)';

  @override
  String get settingsOdometerLabel => 'Current Odometer';

  @override
  String get settingsOdometerError => 'Enter >= 0';

  @override
  String get settingsDriverNameLabel => 'Driver Name';

  @override
  String get settingsOwnerNameLabel => 'Owner Name';

  @override
  String get settingsCurrencyUnitsSection => 'Currency & Units';

  @override
  String get settingsCurrencyCodeLabel => 'Currency Code';

  @override
  String get settingsCurrencyCodeHint => 'COP, USD';

  @override
  String get settingsCurrencySymbolLabel => 'Symbol';

  @override
  String get settingsFuelUnitLabel => 'Fuel Unit';

  @override
  String get settingsSplitSection => 'Settlement Split Rule';

  @override
  String get settingsQuotaLabel => 'Fixed Daily Quota per Active Shift';

  @override
  String get settingsQuotaError => 'Enter valid quota >= 0';

  @override
  String get settingsOwnerShareLabel => 'Owner Share (%)';

  @override
  String settingsDriverShareHelper(String percent) {
    return 'Driver share: $percent%';
  }

  @override
  String get settingsPercentRangeError => 'Enter percentage between 0 and 100';

  @override
  String get settingsSaveButton => 'Save Settings';

  @override
  String get settingsAppPreferencesSection => 'Appearance & Language';

  @override
  String get settingsThemeLabel => 'Theme';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsDataBackupSection => 'Data & Backup';

  @override
  String get settingsLastBackupLabel => 'Last backup';

  @override
  String get settingsLastBackupNever => 'Never';

  @override
  String settingsLocalRecordsSummary(int shifts, int expenses) {
    return '$shifts shifts · $expenses expenses stored locally';
  }

  @override
  String get settingsCreateBackupButton => 'Create Backup (.json)';

  @override
  String get settingsRestoreBackupButton => 'Restore Backup (.json)';

  @override
  String get settingsRestorePreviewTitle => 'Restore Backup?';

  @override
  String get settingsRestorePreviewWarning =>
      'Restoring replaces all current local vehicle, shift, and expense records. This cannot be undone.';

  @override
  String settingsRestorePreviewDate(String date) {
    return 'Backup date: $date';
  }

  @override
  String settingsRestorePreviewVehicle(String vehicle) {
    return 'Vehicle: $vehicle';
  }

  @override
  String settingsRestorePreviewCounts(int shifts, int expenses) {
    return 'Records: $shifts shifts · $expenses expenses';
  }

  @override
  String get settingsRestoreConfirmButton => 'Restore Records';

  @override
  String settingsBackupCreatedShared(String fileName) {
    return 'Backup shared: $fileName';
  }

  @override
  String settingsBackupCreatedSaved(String fileName) {
    return 'Backup saved: $fileName';
  }

  @override
  String settingsBackupSavedAt(String path) {
    return 'Backup saved at $path';
  }

  @override
  String settingsBackupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String settingsRestoreSuccess(int shifts, int expenses) {
    return 'Restored $shifts shifts and $expenses expenses.';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get backupErrorInvalidJson => 'Selected file is not valid JSON.';

  @override
  String get backupErrorUnsupportedVersion =>
      'Unsupported backup format version.';

  @override
  String get backupErrorWrongAppId => 'This file does not belong to RodaSaldo.';

  @override
  String get backupErrorCorruptData =>
      'Backup file is missing required fields or has invalid data.';

  @override
  String get backupErrorBrokenLinks =>
      'Backup contains shifts or expenses linked to missing records.';

  @override
  String settingsAppVersion(String version, String buildNumber) {
    return 'RodaSaldo v$version (Build $buildNumber)';
  }
}
