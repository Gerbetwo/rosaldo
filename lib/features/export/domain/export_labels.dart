import '../../../core/utils/date_helpers.dart';
import '../../expenses/domain/expense.dart';
import '../../settings/domain/vehicle_profile.dart';
import 'export_date_range.dart';

/// Pure-Dart bundle of localized labels consumed by [TextSummaryFormatter] and
/// [ExcelReportGenerator], decoupled from Flutter `BuildContext`.
class ExportReportLabels {
  const ExportReportLabels({
    required this.localeName,
    required this.allTimeLabel,
    required this.notAvailable,
    required this.yesLabel,
    required this.noLabel,
    required this.sheetSummary,
    required this.sheetShifts,
    required this.sheetFuelLog,
    required this.sheetAllExpenses,
    required this.bannerTitle,
    required this.metaVehicle,
    required this.metaPlate,
    required this.metaDriver,
    required this.metaOwner,
    required this.metaPeriod,
    required this.metaGeneratedAt,
    required this.metaCurrency,
    required this.metaFuelUnit,
    required this.metaSplitRule,
    required this.secProfitability,
    required this.colMetric,
    required this.colValue,
    required this.rowGrossFares,
    required this.rowTips,
    required this.rowTotalGrossRevenue,
    required this.rowCashEarnings,
    required this.rowDigitalEarnings,
    required this.rowFuelCost,
    required this.rowNonFuelExpenses,
    required this.rowTotalExpenses,
    required this.rowNetProfit,
    required this.rowProfitMargin,
    required this.ownerShareTemplate,
    required this.driverShareTemplate,
    required this.secOperationalKpis,
    required this.colKpi,
    required this.rowClosedShifts,
    required this.rowOpenShifts,
    required this.rowTotalTrips,
    required this.rowTotalDistanceKm,
    required this.rowTotalHoursWorked,
    required this.rowRevenuePerKm,
    required this.rowCostPerKm,
    required this.rowNetProfitPerKm,
    required this.rowNetProfitPerHr,
    required this.rowAvgFuelEfficiencyTemplate,
    required this.secExpensesByCategory,
    required this.colCategory,
    required this.colEntriesCount,
    required this.colTotalAmount,
    required this.colPercentTotal,
    required this.emptyExpenses,
    required this.secExpensesByPayer,
    required this.colPaidBy,
    required this.emptyShifts,
    required this.emptyFuel,
    required this.totalRow,
    required this.totalAvgRow,
    required this.colDate,
    required this.colStartTime,
    required this.colEndTime,
    required this.colDurationHours,
    required this.colStatus,
    required this.colPlatform,
    required this.colStartOdometer,
    required this.colEndOdometer,
    required this.colDistanceKm,
    required this.colTrips,
    required this.colGrossFares,
    required this.colCash,
    required this.colDigital,
    required this.colTips,
    required this.colTotalRevenue,
    required this.colLinkedExpenses,
    required this.colShiftNet,
    required this.colNotes,
    required this.statusOpen,
    required this.statusClosed,
    required this.colDateTime,
    required this.colOdometerKm,
    required this.colDistanceSincePrev,
    required this.colQuantityTemplate,
    required this.colUnitPrice,
    required this.colTotalCost,
    required this.colFullTank,
    required this.colEfficiencyTemplate,
    required this.colStationVendor,
    required this.colAmount,
    required this.colLinkedShiftDate,
    required this.colVendorStation,
    required this.splitNetOfProfitTemplate,
    required this.splitGrossOfRevenueTemplate,
    required this.splitFixedDailyQuotaTemplate,
    required this.recapHeaderTemplate,
    required this.recapPeriodTemplate,
    this.recapShiftsSummaryBuilder = defaultRecapShiftsSummary,
    required this.recapMarginSuffixTemplate,
    required this.recapFuelCost,
    required this.recapOtherExpenses,
    required this.recapSplitRuleTemplate,
    required this.recapOwnerLineTemplate,
    required this.recapDriverLineTemplate,
    required this.recapPaidByLineTemplate,
    required this.recapSubjectTemplate,
    required this.shareFileSubjectTemplate,
    required this.shareFileTextTemplate,
    required this.feedbackSharedTemplate,
    required this.feedbackSavedTemplate,
    required this.feedbackSavedAtTemplate,
    required this.feedbackShareClosedTemplate,
    required this.feedbackReportSavedAtTemplate,
    required this.feedbackTextShared,
    required this.feedbackShareCancelled,
    required this.feedbackShareUnavailableCopied,
    this.categoryLabels = const <ExpenseCategory, String>{},
    this.paidByLabels = const <ExpensePaidBy, String>{},
    this.fuelUnitLabels = const <FuelUnit, String>{},
  });

  /// Default English label bundle used by pure-Dart tests and callers.
  const ExportReportLabels.english()
    : localeName = 'en',
      allTimeLabel = 'All Time',
      notAvailable = 'N/A',
      yesLabel = 'Yes',
      noLabel = 'No',
      sheetSummary = 'Summary',
      sheetShifts = 'Shifts',
      sheetFuelLog = 'Fuel Log',
      sheetAllExpenses = 'All Expenses',
      bannerTitle = 'RodaSaldo — Financial & Accountability Report',
      metaVehicle = 'Vehicle',
      metaPlate = 'Plate',
      metaDriver = 'Driver',
      metaOwner = 'Owner',
      metaPeriod = 'Report Period',
      metaGeneratedAt = 'Generated At',
      metaCurrency = 'Currency',
      metaFuelUnit = 'Fuel Unit',
      metaSplitRule = 'Split Rule',
      secProfitability = 'Profitability & Settlement',
      colMetric = 'Metric',
      colValue = 'Value',
      rowGrossFares = 'Gross Fares',
      rowTips = 'Tips',
      rowTotalGrossRevenue = 'Total Gross Revenue',
      rowCashEarnings = 'Cash Earnings',
      rowDigitalEarnings = 'Digital Earnings',
      rowFuelCost = 'Fuel Cost',
      rowNonFuelExpenses = 'Non-Fuel Expenses',
      rowTotalExpenses = 'Total Expenses',
      rowNetProfit = 'Net Profit',
      rowProfitMargin = 'Profit Margin (%)',
      ownerShareTemplate = 'Owner Share ({owner})',
      driverShareTemplate = 'Driver Share ({driver})',
      secOperationalKpis = 'Operational KPIs',
      colKpi = 'KPI',
      rowClosedShifts = 'Closed Shifts',
      rowOpenShifts = 'Open Shifts',
      rowTotalTrips = 'Total Trips',
      rowTotalDistanceKm = 'Total Distance (km)',
      rowTotalHoursWorked = 'Total Hours Worked',
      rowRevenuePerKm = 'Revenue / km',
      rowCostPerKm = 'Cost / km',
      rowNetProfitPerKm = 'Net Profit / km',
      rowNetProfitPerHr = 'Net Profit / hr',
      rowAvgFuelEfficiencyTemplate = 'Avg Fuel Efficiency (km/{unit})',
      secExpensesByCategory = 'Expenses by Category',
      colCategory = 'Category',
      colEntriesCount = 'Entries Count',
      colTotalAmount = 'Total Amount',
      colPercentTotal = '% of Total Expenses',
      emptyExpenses = 'No expenses recorded in selected period',
      secExpensesByPayer = 'Expenses by Payer (Paid By)',
      colPaidBy = 'Paid By',
      emptyShifts = 'No shifts recorded in selected period',
      emptyFuel = 'No fuel logs recorded in selected period',
      totalRow = 'TOTAL',
      totalAvgRow = 'TOTAL / AVG',
      colDate = 'Date',
      colStartTime = 'Start Time',
      colEndTime = 'End Time',
      colDurationHours = 'Duration (h)',
      colStatus = 'Status',
      colPlatform = 'Platform',
      colStartOdometer = 'Start Odometer (km)',
      colEndOdometer = 'End Odometer (km)',
      colDistanceKm = 'Distance (km)',
      colTrips = 'Trips',
      colGrossFares = 'Gross Fares',
      colCash = 'Cash',
      colDigital = 'Digital',
      colTips = 'Tips',
      colTotalRevenue = 'Total Revenue',
      colLinkedExpenses = 'Linked Expenses',
      colShiftNet = 'Shift Net',
      colNotes = 'Notes',
      statusOpen = 'Open',
      statusClosed = 'Closed',
      colDateTime = 'Date & Time',
      colOdometerKm = 'Odometer (km)',
      colDistanceSincePrev = 'Distance Since Prev (km)',
      colQuantityTemplate = 'Quantity ({unit})',
      colUnitPrice = 'Unit Price',
      colTotalCost = 'Total Cost',
      colFullTank = 'Full Tank',
      colEfficiencyTemplate = 'Efficiency (km/{unit})',
      colStationVendor = 'Station / Vendor',
      colAmount = 'Amount',
      colLinkedShiftDate = 'Linked Shift Date',
      colVendorStation = 'Vendor / Station',
      splitNetOfProfitTemplate = '{percent} of Net Profit',
      splitGrossOfRevenueTemplate = '{percent} of Gross Revenue',
      splitFixedDailyQuotaTemplate = 'Fixed Daily Quota ({amount}/shift)',
      recapHeaderTemplate = 'RodaSaldo Settlement — {vehicle}',
      recapPeriodTemplate = 'Period: {period}',
      recapShiftsSummaryBuilder = defaultRecapShiftsSummary,
      recapMarginSuffixTemplate = ' ({margin}% margin)',
      recapFuelCost = 'Fuel Cost',
      recapOtherExpenses = 'Other Expenses',
      recapSplitRuleTemplate = 'Split Rule: {rule}',
      recapOwnerLineTemplate = 'Owner ({owner}): {amount}',
      recapDriverLineTemplate = 'Driver ({driver}): {amount}',
      recapPaidByLineTemplate = 'Paid By: {breakdown}',
      recapSubjectTemplate = 'RodaSaldo Report: {vehicle} ({period})',
      shareFileSubjectTemplate = 'RodaSaldo Report: {fileName}',
      shareFileTextTemplate = 'RodaSaldo Excel Report ({fileName})',
      feedbackSharedTemplate = 'Shared {fileName}',
      feedbackSavedTemplate = 'Saved {fileName}',
      feedbackSavedAtTemplate = 'Saved Excel report at {path}',
      feedbackShareClosedTemplate = 'Share closed ({fileName})',
      feedbackReportSavedAtTemplate = 'Report saved at {path}',
      feedbackTextShared = 'Text recap shared.',
      feedbackShareCancelled = 'Share cancelled.',
      feedbackShareUnavailableCopied =
          'Share unavailable; settlement recap copied to clipboard.',
      categoryLabels = const <ExpenseCategory, String>{},
      paidByLabels = const <ExpensePaidBy, String>{},
      fuelUnitLabels = const <FuelUnit, String>{};

  final String localeName;
  final String allTimeLabel;
  final String notAvailable;
  final String yesLabel;
  final String noLabel;
  final String sheetSummary;
  final String sheetShifts;
  final String sheetFuelLog;
  final String sheetAllExpenses;
  final String bannerTitle;
  final String metaVehicle;
  final String metaPlate;
  final String metaDriver;
  final String metaOwner;
  final String metaPeriod;
  final String metaGeneratedAt;
  final String metaCurrency;
  final String metaFuelUnit;
  final String metaSplitRule;
  final String secProfitability;
  final String colMetric;
  final String colValue;
  final String rowGrossFares;
  final String rowTips;
  final String rowTotalGrossRevenue;
  final String rowCashEarnings;
  final String rowDigitalEarnings;
  final String rowFuelCost;
  final String rowNonFuelExpenses;
  final String rowTotalExpenses;
  final String rowNetProfit;
  final String rowProfitMargin;
  final String ownerShareTemplate;
  final String driverShareTemplate;
  final String secOperationalKpis;
  final String colKpi;
  final String rowClosedShifts;
  final String rowOpenShifts;
  final String rowTotalTrips;
  final String rowTotalDistanceKm;
  final String rowTotalHoursWorked;
  final String rowRevenuePerKm;
  final String rowCostPerKm;
  final String rowNetProfitPerKm;
  final String rowNetProfitPerHr;
  final String rowAvgFuelEfficiencyTemplate;
  final String secExpensesByCategory;
  final String colCategory;
  final String colEntriesCount;
  final String colTotalAmount;
  final String colPercentTotal;
  final String emptyExpenses;
  final String secExpensesByPayer;
  final String colPaidBy;
  final String emptyShifts;
  final String emptyFuel;
  final String totalRow;
  final String totalAvgRow;
  final String colDate;
  final String colStartTime;
  final String colEndTime;
  final String colDurationHours;
  final String colStatus;
  final String colPlatform;
  final String colStartOdometer;
  final String colEndOdometer;
  final String colDistanceKm;
  final String colTrips;
  final String colGrossFares;
  final String colCash;
  final String colDigital;
  final String colTips;
  final String colTotalRevenue;
  final String colLinkedExpenses;
  final String colShiftNet;
  final String colNotes;
  final String statusOpen;
  final String statusClosed;
  final String colDateTime;
  final String colOdometerKm;
  final String colDistanceSincePrev;
  final String colQuantityTemplate;
  final String colUnitPrice;
  final String colTotalCost;
  final String colFullTank;
  final String colEfficiencyTemplate;
  final String colStationVendor;
  final String colAmount;
  final String colLinkedShiftDate;
  final String colVendorStation;
  final String splitNetOfProfitTemplate;
  final String splitGrossOfRevenueTemplate;
  final String splitFixedDailyQuotaTemplate;
  final String recapHeaderTemplate;
  final String recapPeriodTemplate;
  final String Function(int total, int closed, int distance)
  recapShiftsSummaryBuilder;
  final String recapMarginSuffixTemplate;
  final String recapFuelCost;
  final String recapOtherExpenses;
  final String recapSplitRuleTemplate;
  final String recapOwnerLineTemplate;
  final String recapDriverLineTemplate;
  final String recapPaidByLineTemplate;
  final String recapSubjectTemplate;
  final String shareFileSubjectTemplate;
  final String shareFileTextTemplate;
  final String feedbackSharedTemplate;
  final String feedbackSavedTemplate;
  final String feedbackSavedAtTemplate;
  final String feedbackShareClosedTemplate;
  final String feedbackReportSavedAtTemplate;
  final String feedbackTextShared;
  final String feedbackShareCancelled;
  final String feedbackShareUnavailableCopied;
  final Map<ExpenseCategory, String> categoryLabels;
  final Map<ExpensePaidBy, String> paidByLabels;
  final Map<FuelUnit, String> fuelUnitLabels;

  String categoryLabel(ExpenseCategory category) =>
      categoryLabels[category] ?? category.label;

  String paidByLabel(ExpensePaidBy paidBy) =>
      paidByLabels[paidBy] ?? paidBy.label;

  String fuelUnitLabel(FuelUnit unit) => fuelUnitLabels[unit] ?? unit.label;

  String formatDateRange(ExportDateRange range) {
    return DateHelpers.formatReadableRange(
      range.start,
      range.end,
      localeName: localeName,
      allTimeLabel: allTimeLabel,
    );
  }

  String ownerShareLabel(String owner) =>
      ownerShareTemplate.replaceAll('{owner}', owner);

  String driverShareLabel(String driver) =>
      driverShareTemplate.replaceAll('{driver}', driver);

  String avgFuelEfficiencyLabel(String unit) =>
      rowAvgFuelEfficiencyTemplate.replaceAll('{unit}', unit);

  String quantityColumnLabel(String unit) =>
      colQuantityTemplate.replaceAll('{unit}', unit);

  String efficiencyColumnLabel(String unit) =>
      colEfficiencyTemplate.replaceAll('{unit}', unit);

  String splitNetOfProfit(String percent) =>
      splitNetOfProfitTemplate.replaceAll('{percent}', percent);

  String splitGrossOfRevenue(String percent) =>
      splitGrossOfRevenueTemplate.replaceAll('{percent}', percent);

  String splitFixedDailyQuota(String amount) =>
      splitFixedDailyQuotaTemplate.replaceAll('{amount}', amount);

  String recapHeader(String vehicle) =>
      recapHeaderTemplate.replaceAll('{vehicle}', vehicle);

  String recapPeriod(String period) =>
      recapPeriodTemplate.replaceAll('{period}', period);

  static String defaultRecapShiftsSummary(int total, int closed, int distance) {
    return 'Shifts: $total ($closed closed) · Distance: $distance km';
  }

  String recapShiftsSummary(int total, int closed, int distance) =>
      recapShiftsSummaryBuilder(total, closed, distance);

  String recapMarginSuffix(String margin) =>
      recapMarginSuffixTemplate.replaceAll('{margin}', margin);

  String recapSplitRule(String rule) =>
      recapSplitRuleTemplate.replaceAll('{rule}', rule);

  String recapOwnerLine(String owner, String amount) => recapOwnerLineTemplate
      .replaceAll('{owner}', owner)
      .replaceAll('{amount}', amount);

  String recapDriverLine(String driver, String amount) =>
      recapDriverLineTemplate
          .replaceAll('{driver}', driver)
          .replaceAll('{amount}', amount);

  String recapPaidByLine(String breakdown) =>
      recapPaidByLineTemplate.replaceAll('{breakdown}', breakdown);

  String recapSubject(String vehicle, String period) => recapSubjectTemplate
      .replaceAll('{vehicle}', vehicle)
      .replaceAll('{period}', period);

  String shareFileSubject(String fileName) =>
      shareFileSubjectTemplate.replaceAll('{fileName}', fileName);

  String shareFileText(String fileName) =>
      shareFileTextTemplate.replaceAll('{fileName}', fileName);

  String feedbackShared(String fileName) =>
      feedbackSharedTemplate.replaceAll('{fileName}', fileName);

  String feedbackSaved(String fileName) =>
      feedbackSavedTemplate.replaceAll('{fileName}', fileName);

  String feedbackSavedAt(String path) =>
      feedbackSavedAtTemplate.replaceAll('{path}', path);

  String feedbackShareClosed(String fileName) =>
      feedbackShareClosedTemplate.replaceAll('{fileName}', fileName);

  String feedbackReportSavedAt(String path) =>
      feedbackReportSavedAtTemplate.replaceAll('{path}', path);
}
