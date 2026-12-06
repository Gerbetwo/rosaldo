import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application brand name
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo'**
  String get appTitle;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get navShifts;

  /// No description provided for @navExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get navExpenses;

  /// No description provided for @navExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get navExport;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// No description provided for @commonNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get commonNotAvailable;

  /// No description provided for @commonToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get commonToday;

  /// No description provided for @commonYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get commonYesterday;

  /// No description provided for @commonAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// No description provided for @commonRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get commonRequired;

  /// No description provided for @commonInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid input'**
  String get commonInvalidInput;

  /// No description provided for @fuelUnitGallons.
  ///
  /// In en, this message translates to:
  /// **'Gallons'**
  String get fuelUnitGallons;

  /// No description provided for @fuelUnitLiters.
  ///
  /// In en, this message translates to:
  /// **'Liters'**
  String get fuelUnitLiters;

  /// No description provided for @splitModeNet.
  ///
  /// In en, this message translates to:
  /// **'% Net'**
  String get splitModeNet;

  /// No description provided for @splitModeGross.
  ///
  /// In en, this message translates to:
  /// **'% Gross'**
  String get splitModeGross;

  /// No description provided for @splitModeQuota.
  ///
  /// In en, this message translates to:
  /// **'Quota'**
  String get splitModeQuota;

  /// No description provided for @splitRuleNetPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Net'**
  String splitRuleNetPercent(String percent);

  /// No description provided for @splitRuleGrossPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Gross'**
  String splitRuleGrossPercent(String percent);

  /// No description provided for @splitRuleQuotaShift.
  ///
  /// In en, this message translates to:
  /// **'Quota {amount}/shift'**
  String splitRuleQuotaShift(String amount);

  /// No description provided for @splitRuleNetOfProfit.
  ///
  /// In en, this message translates to:
  /// **'{percent} of Net Profit'**
  String splitRuleNetOfProfit(String percent);

  /// No description provided for @splitRuleGrossOfRevenue.
  ///
  /// In en, this message translates to:
  /// **'{percent} of Gross Revenue'**
  String splitRuleGrossOfRevenue(String percent);

  /// No description provided for @splitRuleFixedDailyQuota.
  ///
  /// In en, this message translates to:
  /// **'Fixed Daily Quota ({amount}/shift)'**
  String splitRuleFixedDailyQuota(String amount);

  /// No description provided for @periodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get periodToday;

  /// No description provided for @periodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get periodMonth;

  /// No description provided for @periodAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get periodAll;

  /// No description provided for @categoryFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get categoryFuel;

  /// No description provided for @categoryCommission.
  ///
  /// In en, this message translates to:
  /// **'Commission'**
  String get categoryCommission;

  /// No description provided for @categoryMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get categoryMaintenance;

  /// No description provided for @categoryCarWash.
  ///
  /// In en, this message translates to:
  /// **'Car Wash'**
  String get categoryCarWash;

  /// No description provided for @categoryTolls.
  ///
  /// In en, this message translates to:
  /// **'Tolls'**
  String get categoryTolls;

  /// No description provided for @categoryParking.
  ///
  /// In en, this message translates to:
  /// **'Parking'**
  String get categoryParking;

  /// No description provided for @categoryFines.
  ///
  /// In en, this message translates to:
  /// **'Fines'**
  String get categoryFines;

  /// No description provided for @categoryInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get categoryInsurance;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @paidByCarCash.
  ///
  /// In en, this message translates to:
  /// **'Car Cash'**
  String get paidByCarCash;

  /// No description provided for @paidByDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get paidByDriver;

  /// No description provided for @paidByOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get paidByOwner;

  /// No description provided for @dashboardLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading dashboard: {error}'**
  String dashboardLoadError(String error);

  /// No description provided for @dashboardQuickFuel.
  ///
  /// In en, this message translates to:
  /// **'+ Log Fuel'**
  String get dashboardQuickFuel;

  /// No description provided for @dashboardQuickExpense.
  ///
  /// In en, this message translates to:
  /// **'+ Log Expense'**
  String get dashboardQuickExpense;

  /// No description provided for @dashboardEmptyPeriod.
  ///
  /// In en, this message translates to:
  /// **'No shifts or expenses logged for {periodLabel} yet. Start a shift or log a fuel refill above.'**
  String dashboardEmptyPeriod(String periodLabel);

  /// No description provided for @dashboardShiftActive.
  ///
  /// In en, this message translates to:
  /// **'Shift Active · {platform}'**
  String dashboardShiftActive(String platform);

  /// No description provided for @dashboardShiftStartedDetails.
  ///
  /// In en, this message translates to:
  /// **'Started {time} · {duration} · {odometer} km'**
  String dashboardShiftStartedDetails(
    String time,
    String duration,
    int odometer,
  );

  /// No description provided for @dashboardEndShift.
  ///
  /// In en, this message translates to:
  /// **'End Shift'**
  String get dashboardEndShift;

  /// No description provided for @dashboardReadyToDrive.
  ///
  /// In en, this message translates to:
  /// **'Ready to Drive'**
  String get dashboardReadyToDrive;

  /// No description provided for @dashboardOdometerReading.
  ///
  /// In en, this message translates to:
  /// **'Odometer: {odometer} km'**
  String dashboardOdometerReading(int odometer);

  /// No description provided for @dashboardLogPastShift.
  ///
  /// In en, this message translates to:
  /// **'Log Past Shift'**
  String get dashboardLogPastShift;

  /// No description provided for @dashboardStartShift.
  ///
  /// In en, this message translates to:
  /// **'Start Shift'**
  String get dashboardStartShift;

  /// No description provided for @dashboardNetProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get dashboardNetProfit;

  /// No description provided for @dashboardMarginBadge.
  ///
  /// In en, this message translates to:
  /// **'{margin}% margin'**
  String dashboardMarginBadge(String margin);

  /// No description provided for @dashboardGrossRevenue.
  ///
  /// In en, this message translates to:
  /// **'Gross Revenue'**
  String get dashboardGrossRevenue;

  /// No description provided for @dashboardTotalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get dashboardTotalExpenses;

  /// No description provided for @dashboardSettlementBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Settlement Breakdown'**
  String get dashboardSettlementBreakdown;

  /// No description provided for @dashboardDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get dashboardDistance;

  /// No description provided for @dashboardNetPerKm.
  ///
  /// In en, this message translates to:
  /// **'Net / km'**
  String get dashboardNetPerKm;

  /// No description provided for @dashboardFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Fuel Cost'**
  String get dashboardFuelCost;

  /// No description provided for @dashboardAvgKmPerUnit.
  ///
  /// In en, this message translates to:
  /// **'Avg km / {unit}'**
  String dashboardAvgKmPerUnit(String unit);

  /// No description provided for @shiftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get shiftsTitle;

  /// No description provided for @shiftsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading shifts: {error}'**
  String shiftsLoadError(String error);

  /// No description provided for @shiftsDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Shift?'**
  String get shiftsDeleteDialogTitle;

  /// No description provided for @shiftsDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Remove the {platform} shift from {date}? Linked expenses will remain unlinked.'**
  String shiftsDeleteDialogBody(String platform, String date);

  /// No description provided for @shiftsDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Shift deleted.'**
  String get shiftsDeletedSnackbar;

  /// No description provided for @shiftsLogPastTooltip.
  ///
  /// In en, this message translates to:
  /// **'Log Past Shift'**
  String get shiftsLogPastTooltip;

  /// No description provided for @shiftsStartShort.
  ///
  /// In en, this message translates to:
  /// **'+ Start'**
  String get shiftsStartShort;

  /// No description provided for @shiftsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No work shifts logged yet'**
  String get shiftsEmptyTitle;

  /// No description provided for @shiftsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Start your shift when you hit the road or log a completed shift in seconds.'**
  String get shiftsEmptyBody;

  /// No description provided for @shiftsLogCompletedButton.
  ///
  /// In en, this message translates to:
  /// **'Log Completed Shift'**
  String get shiftsLogCompletedButton;

  /// No description provided for @shiftsCardStartedOpen.
  ///
  /// In en, this message translates to:
  /// **'Started {time} · Open'**
  String shiftsCardStartedOpen(String time);

  /// No description provided for @shiftsCardOpenBadge.
  ///
  /// In en, this message translates to:
  /// **'OPEN'**
  String get shiftsCardOpenBadge;

  /// No description provided for @shiftsCardTripsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} trips'**
  String shiftsCardTripsCount(int count);

  /// No description provided for @shiftsCardStartOdo.
  ///
  /// In en, this message translates to:
  /// **'Start odo: {odometer} km'**
  String shiftsCardStartOdo(int odometer);

  /// No description provided for @shiftsCardActiveStatus.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get shiftsCardActiveStatus;

  /// No description provided for @shiftsDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Shift'**
  String get shiftsDeleteTooltip;

  /// No description provided for @shiftStartedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Shift started.'**
  String get shiftStartedSnackbar;

  /// No description provided for @shiftClosedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Shift closed and saved.'**
  String get shiftClosedSnackbar;

  /// No description provided for @shiftCompletedLoggedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Completed shift logged.'**
  String get shiftCompletedLoggedSnackbar;

  /// No description provided for @shiftUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Shift updated.'**
  String get shiftUpdatedSnackbar;

  /// No description provided for @shiftSaveErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not save shift: {error}'**
  String shiftSaveErrorSnackbar(String error);

  /// No description provided for @shiftSheetTitleStart.
  ///
  /// In en, this message translates to:
  /// **'Start Work Shift'**
  String get shiftSheetTitleStart;

  /// No description provided for @shiftSheetTitleEnd.
  ///
  /// In en, this message translates to:
  /// **'End Work Shift'**
  String get shiftSheetTitleEnd;

  /// No description provided for @shiftSheetTitleLogCompleted.
  ///
  /// In en, this message translates to:
  /// **'Log Completed Shift'**
  String get shiftSheetTitleLogCompleted;

  /// No description provided for @shiftSheetTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Shift'**
  String get shiftSheetTitleEdit;

  /// No description provided for @shiftStartedAtOdoBanner.
  ///
  /// In en, this message translates to:
  /// **'Started at {time} · Start Odo: {odometer} km'**
  String shiftStartedAtOdoBanner(String time, int odometer);

  /// No description provided for @shiftStartOdometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Odometer (km)'**
  String get shiftStartOdometerLabel;

  /// No description provided for @shiftStartOdometerError.
  ///
  /// In en, this message translates to:
  /// **'Enter valid starting odometer'**
  String get shiftStartOdometerError;

  /// No description provided for @shiftPickStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start {dateTime}'**
  String shiftPickStartLabel(String dateTime);

  /// No description provided for @shiftPickEndLabel.
  ///
  /// In en, this message translates to:
  /// **'End {dateTime}'**
  String shiftPickEndLabel(String dateTime);

  /// No description provided for @shiftEndOdometerLabel.
  ///
  /// In en, this message translates to:
  /// **'End Odometer (km)'**
  String get shiftEndOdometerLabel;

  /// No description provided for @shiftEndOdometerRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Enter ending odometer'**
  String get shiftEndOdometerRequiredError;

  /// No description provided for @shiftEndOdometerRangeError.
  ///
  /// In en, this message translates to:
  /// **'Must be >= start odometer ({startOdometer} km)'**
  String shiftEndOdometerRangeError(int startOdometer);

  /// No description provided for @shiftGrossEarningsLabel.
  ///
  /// In en, this message translates to:
  /// **'Gross Earnings'**
  String get shiftGrossEarningsLabel;

  /// No description provided for @shiftGrossEarningsRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Enter gross earnings (0 if none)'**
  String get shiftGrossEarningsRequiredError;

  /// No description provided for @shiftInvalidAmountError.
  ///
  /// In en, this message translates to:
  /// **'Enter valid amount'**
  String get shiftInvalidAmountError;

  /// No description provided for @shiftSplitCashDigitalTips.
  ///
  /// In en, this message translates to:
  /// **'Split Cash / Digital & Tips'**
  String get shiftSplitCashDigitalTips;

  /// No description provided for @shiftCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get shiftCashLabel;

  /// No description provided for @shiftDigitalLabel.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get shiftDigitalLabel;

  /// No description provided for @shiftTipsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get shiftTipsLabel;

  /// No description provided for @shiftTripsOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Trips (optional)'**
  String get shiftTripsOptionalLabel;

  /// No description provided for @shiftNotesOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get shiftNotesOptionalLabel;

  /// No description provided for @shiftPlatformLabel.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get shiftPlatformLabel;

  /// No description provided for @shiftLogCompletedInstead.
  ///
  /// In en, this message translates to:
  /// **'Log Completed Shift Instead'**
  String get shiftLogCompletedInstead;

  /// No description provided for @shiftSubmitClose.
  ///
  /// In en, this message translates to:
  /// **'Close Shift'**
  String get shiftSubmitClose;

  /// No description provided for @shiftSubmitSaveCompleted.
  ///
  /// In en, this message translates to:
  /// **'Save Completed Shift'**
  String get shiftSubmitSaveCompleted;

  /// No description provided for @shiftSubmitUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Shift'**
  String get shiftSubmitUpdate;

  /// No description provided for @expensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses & Fuel'**
  String get expensesTitle;

  /// No description provided for @expensesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading expenses: {error}'**
  String expensesLoadError(String error);

  /// No description provided for @expensesDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Expense?'**
  String get expensesDeleteDialogTitle;

  /// No description provided for @expensesDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Remove this {category} entry from {date}?'**
  String expensesDeleteDialogBody(String category, String date);

  /// No description provided for @expensesDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Expense deleted.'**
  String get expensesDeletedSnackbar;

  /// No description provided for @expensesPlusFuel.
  ///
  /// In en, this message translates to:
  /// **'+ Fuel'**
  String get expensesPlusFuel;

  /// No description provided for @expensesPlusExpense.
  ///
  /// In en, this message translates to:
  /// **'+ Expense'**
  String get expensesPlusExpense;

  /// No description provided for @expensesEmptyAllTitle.
  ///
  /// In en, this message translates to:
  /// **'No expenses logged yet'**
  String get expensesEmptyAllTitle;

  /// No description provided for @expensesEmptyCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No {category} expenses'**
  String expensesEmptyCategoryTitle(String category);

  /// No description provided for @expensesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Log fuel stops, commissions, car washes, and maintenance in seconds.'**
  String get expensesEmptyBody;

  /// No description provided for @expensesFullTankTag.
  ///
  /// In en, this message translates to:
  /// **'Full Tank'**
  String get expensesFullTankTag;

  /// No description provided for @expensesDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Expense'**
  String get expensesDeleteTooltip;

  /// No description provided for @quickExpenseUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Expense updated.'**
  String get quickExpenseUpdatedSnackbar;

  /// No description provided for @quickExpenseSavedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Expense saved.'**
  String get quickExpenseSavedSnackbar;

  /// No description provided for @quickExpenseSaveErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not save expense: {error}'**
  String quickExpenseSaveErrorSnackbar(String error);

  /// No description provided for @quickExpenseTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get quickExpenseTitleEdit;

  /// No description provided for @quickExpenseTitleNew.
  ///
  /// In en, this message translates to:
  /// **'Quick Expense'**
  String get quickExpenseTitleNew;

  /// No description provided for @quickExpenseAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get quickExpenseAmountLabel;

  /// No description provided for @quickExpenseAmountError.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0'**
  String get quickExpenseAmountError;

  /// No description provided for @quickExpensePaidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid By'**
  String get quickExpensePaidByLabel;

  /// No description provided for @quickExpenseOdometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Odometer (km)'**
  String get quickExpenseOdometerLabel;

  /// No description provided for @quickExpenseNotesVendorLabel.
  ///
  /// In en, this message translates to:
  /// **'Note / Vendor (optional)'**
  String get quickExpenseNotesVendorLabel;

  /// No description provided for @quickExpenseSubmitUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Expense'**
  String get quickExpenseSubmitUpdate;

  /// No description provided for @quickExpenseSubmitSave.
  ///
  /// In en, this message translates to:
  /// **'Save Expense'**
  String get quickExpenseSubmitSave;

  /// No description provided for @quickFuelUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Fuel log updated.'**
  String get quickFuelUpdatedSnackbar;

  /// No description provided for @quickFuelSavedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Fuel refill saved.'**
  String get quickFuelSavedSnackbar;

  /// No description provided for @quickFuelSaveErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not save fuel log: {error}'**
  String quickFuelSaveErrorSnackbar(String error);

  /// No description provided for @quickFuelTitleEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit Fuel Refill'**
  String get quickFuelTitleEdit;

  /// No description provided for @quickFuelTitleNew.
  ///
  /// In en, this message translates to:
  /// **'Quick Fuel Refill'**
  String get quickFuelTitleNew;

  /// No description provided for @quickFuelTotalCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Cost'**
  String get quickFuelTotalCostLabel;

  /// No description provided for @quickFuelAutoCalcFromQtyPrice.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculated from quantity & unit price'**
  String get quickFuelAutoCalcFromQtyPrice;

  /// No description provided for @quickFuelTotalCostError.
  ///
  /// In en, this message translates to:
  /// **'Enter a fuel cost greater than 0'**
  String get quickFuelTotalCostError;

  /// No description provided for @quickFuelQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity ({unit})'**
  String quickFuelQuantityLabel(String unit);

  /// No description provided for @quickFuelAutoCalculated.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculated'**
  String get quickFuelAutoCalculated;

  /// No description provided for @quickFuelUnitPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price / {unit}'**
  String quickFuelUnitPriceLabel(String unit);

  /// No description provided for @quickFuelInvalidKmError.
  ///
  /// In en, this message translates to:
  /// **'Enter valid km'**
  String get quickFuelInvalidKmError;

  /// No description provided for @quickFuelFullTankSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Improves tank-to-tank fuel efficiency accuracy'**
  String get quickFuelFullTankSubtitle;

  /// No description provided for @quickFuelStationLabel.
  ///
  /// In en, this message translates to:
  /// **'Gas Station (optional)'**
  String get quickFuelStationLabel;

  /// No description provided for @quickFuelAddStation.
  ///
  /// In en, this message translates to:
  /// **'Add station name'**
  String get quickFuelAddStation;

  /// No description provided for @quickFuelSubmitUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update Fuel Log'**
  String get quickFuelSubmitUpdate;

  /// No description provided for @quickFuelSubmitSave.
  ///
  /// In en, this message translates to:
  /// **'Save Fuel'**
  String get quickFuelSubmitSave;

  /// No description provided for @exportPresetThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get exportPresetThisWeek;

  /// No description provided for @exportPresetLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last Week'**
  String get exportPresetLastWeek;

  /// No description provided for @exportPresetThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get exportPresetThisMonth;

  /// No description provided for @exportPresetLastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get exportPresetLastMonth;

  /// No description provided for @exportPresetToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get exportPresetToday;

  /// No description provided for @exportPresetAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get exportPresetAllTime;

  /// No description provided for @exportPresetCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get exportPresetCustom;

  /// No description provided for @exportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export & Share'**
  String get exportTitle;

  /// No description provided for @exportLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error preparing export: {error}'**
  String exportLoadError(String error);

  /// No description provided for @exportFailedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportFailedSnackbar(String error);

  /// No description provided for @exportRecapCopiedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Settlement recap copied to clipboard.'**
  String get exportRecapCopiedSnackbar;

  /// No description provided for @exportDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Export File?'**
  String get exportDeleteDialogTitle;

  /// No description provided for @exportDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{fileName}\" from local storage?'**
  String exportDeleteDialogBody(String fileName);

  /// No description provided for @exportDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Deleted {fileName}.'**
  String exportDeletedSnackbar(String fileName);

  /// No description provided for @exportGeneratingButton.
  ///
  /// In en, this message translates to:
  /// **'Generating Workbook...'**
  String get exportGeneratingButton;

  /// No description provided for @exportExcelShareButton.
  ///
  /// In en, this message translates to:
  /// **'Export & Share Excel (.xlsx)'**
  String get exportExcelShareButton;

  /// No description provided for @exportShareTextButton.
  ///
  /// In en, this message translates to:
  /// **'Share Text Recap'**
  String get exportShareTextButton;

  /// No description provided for @exportCopyRecapButton.
  ///
  /// In en, this message translates to:
  /// **'Copy Recap'**
  String get exportCopyRecapButton;

  /// No description provided for @exportRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Exports'**
  String get exportRecentTitle;

  /// No description provided for @exportRecentLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not read saved exports: {error}'**
  String exportRecentLoadError(String error);

  /// No description provided for @exportRecentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No exported .xlsx files saved yet.'**
  String get exportRecentEmpty;

  /// No description provided for @exportPreviewCounts.
  ///
  /// In en, this message translates to:
  /// **'{shifts} Shifts · {fuelLogs} Fuel Logs · {expenses} Expenses'**
  String exportPreviewCounts(int shifts, int fuelLogs, int expenses);

  /// No description provided for @exportEmptyPeriod.
  ///
  /// In en, this message translates to:
  /// **'No shifts or expenses found for {range}. Choose another date range or log records first.'**
  String exportEmptyPeriod(String range);

  /// No description provided for @exportPartyShareLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} Share'**
  String exportPartyShareLabel(String name);

  /// No description provided for @exportShareReportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share Report'**
  String get exportShareReportTooltip;

  /// No description provided for @exportDeleteReportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Report'**
  String get exportDeleteReportTooltip;

  /// No description provided for @exportFeedbackShared.
  ///
  /// In en, this message translates to:
  /// **'Shared {fileName}'**
  String exportFeedbackShared(String fileName);

  /// No description provided for @exportFeedbackSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {fileName}'**
  String exportFeedbackSaved(String fileName);

  /// No description provided for @exportFeedbackSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Saved Excel report at {path}'**
  String exportFeedbackSavedAt(String path);

  /// No description provided for @exportFeedbackShareClosed.
  ///
  /// In en, this message translates to:
  /// **'Share closed ({fileName})'**
  String exportFeedbackShareClosed(String fileName);

  /// No description provided for @exportFeedbackReportSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Report saved at {path}'**
  String exportFeedbackReportSavedAt(String path);

  /// No description provided for @exportFeedbackTextShared.
  ///
  /// In en, this message translates to:
  /// **'Text recap shared.'**
  String get exportFeedbackTextShared;

  /// No description provided for @exportFeedbackShareCancelled.
  ///
  /// In en, this message translates to:
  /// **'Share cancelled.'**
  String get exportFeedbackShareCancelled;

  /// No description provided for @exportFeedbackShareUnavailableCopied.
  ///
  /// In en, this message translates to:
  /// **'Share unavailable; settlement recap copied to clipboard.'**
  String get exportFeedbackShareUnavailableCopied;

  /// No description provided for @recapHeader.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo Settlement — {vehicle}'**
  String recapHeader(String vehicle);

  /// No description provided for @recapPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period: {period}'**
  String recapPeriod(String period);

  /// No description provided for @recapShiftsSummary.
  ///
  /// In en, this message translates to:
  /// **'Shifts: {total} ({closed} closed) · Distance: {distance} km'**
  String recapShiftsSummary(int total, int closed, int distance);

  /// No description provided for @recapMarginSuffix.
  ///
  /// In en, this message translates to:
  /// **' ({margin}% margin)'**
  String recapMarginSuffix(String margin);

  /// No description provided for @recapFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Fuel Cost'**
  String get recapFuelCost;

  /// No description provided for @recapOtherExpenses.
  ///
  /// In en, this message translates to:
  /// **'Other Expenses'**
  String get recapOtherExpenses;

  /// No description provided for @recapSplitRule.
  ///
  /// In en, this message translates to:
  /// **'Split Rule: {rule}'**
  String recapSplitRule(String rule);

  /// No description provided for @recapOwnerLine.
  ///
  /// In en, this message translates to:
  /// **'Owner ({owner}): {amount}'**
  String recapOwnerLine(String owner, String amount);

  /// No description provided for @recapDriverLine.
  ///
  /// In en, this message translates to:
  /// **'Driver ({driver}): {amount}'**
  String recapDriverLine(String driver, String amount);

  /// No description provided for @recapPaidByLine.
  ///
  /// In en, this message translates to:
  /// **'Paid By: {breakdown}'**
  String recapPaidByLine(String breakdown);

  /// No description provided for @recapSubject.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo Report: {vehicle} ({period})'**
  String recapSubject(String vehicle, String period);

  /// No description provided for @recapShareFileSubject.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo Report: {fileName}'**
  String recapShareFileSubject(String fileName);

  /// No description provided for @recapShareFileText.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo Excel Report ({fileName})'**
  String recapShareFileText(String fileName);

  /// No description provided for @excelSheetSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get excelSheetSummary;

  /// No description provided for @excelSheetShifts.
  ///
  /// In en, this message translates to:
  /// **'Shifts'**
  String get excelSheetShifts;

  /// No description provided for @excelSheetFuelLog.
  ///
  /// In en, this message translates to:
  /// **'Fuel Log'**
  String get excelSheetFuelLog;

  /// No description provided for @excelSheetAllExpenses.
  ///
  /// In en, this message translates to:
  /// **'All Expenses'**
  String get excelSheetAllExpenses;

  /// No description provided for @excelBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo — Financial & Accountability Report'**
  String get excelBannerTitle;

  /// No description provided for @excelMetaVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get excelMetaVehicle;

  /// No description provided for @excelMetaPlate.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get excelMetaPlate;

  /// No description provided for @excelMetaDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get excelMetaDriver;

  /// No description provided for @excelMetaOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get excelMetaOwner;

  /// No description provided for @excelMetaPeriod.
  ///
  /// In en, this message translates to:
  /// **'Report Period'**
  String get excelMetaPeriod;

  /// No description provided for @excelMetaGeneratedAt.
  ///
  /// In en, this message translates to:
  /// **'Generated At'**
  String get excelMetaGeneratedAt;

  /// No description provided for @excelMetaCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get excelMetaCurrency;

  /// No description provided for @excelMetaFuelUnit.
  ///
  /// In en, this message translates to:
  /// **'Fuel Unit'**
  String get excelMetaFuelUnit;

  /// No description provided for @excelMetaSplitRule.
  ///
  /// In en, this message translates to:
  /// **'Split Rule'**
  String get excelMetaSplitRule;

  /// No description provided for @excelSecProfitability.
  ///
  /// In en, this message translates to:
  /// **'Profitability & Settlement'**
  String get excelSecProfitability;

  /// No description provided for @excelColMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get excelColMetric;

  /// No description provided for @excelColValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get excelColValue;

  /// No description provided for @excelRowGrossFares.
  ///
  /// In en, this message translates to:
  /// **'Gross Fares'**
  String get excelRowGrossFares;

  /// No description provided for @excelRowTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get excelRowTips;

  /// No description provided for @excelRowTotalGrossRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Gross Revenue'**
  String get excelRowTotalGrossRevenue;

  /// No description provided for @excelRowCashEarnings.
  ///
  /// In en, this message translates to:
  /// **'Cash Earnings'**
  String get excelRowCashEarnings;

  /// No description provided for @excelRowDigitalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Digital Earnings'**
  String get excelRowDigitalEarnings;

  /// No description provided for @excelRowFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Fuel Cost'**
  String get excelRowFuelCost;

  /// No description provided for @excelRowNonFuelExpenses.
  ///
  /// In en, this message translates to:
  /// **'Non-Fuel Expenses'**
  String get excelRowNonFuelExpenses;

  /// No description provided for @excelRowTotalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get excelRowTotalExpenses;

  /// No description provided for @excelRowNetProfit.
  ///
  /// In en, this message translates to:
  /// **'Net Profit'**
  String get excelRowNetProfit;

  /// No description provided for @excelRowProfitMargin.
  ///
  /// In en, this message translates to:
  /// **'Profit Margin (%)'**
  String get excelRowProfitMargin;

  /// No description provided for @excelRowOwnerShare.
  ///
  /// In en, this message translates to:
  /// **'Owner Share ({owner})'**
  String excelRowOwnerShare(String owner);

  /// No description provided for @excelRowDriverShare.
  ///
  /// In en, this message translates to:
  /// **'Driver Share ({driver})'**
  String excelRowDriverShare(String driver);

  /// No description provided for @excelSecOperationalKpis.
  ///
  /// In en, this message translates to:
  /// **'Operational KPIs'**
  String get excelSecOperationalKpis;

  /// No description provided for @excelColKpi.
  ///
  /// In en, this message translates to:
  /// **'KPI'**
  String get excelColKpi;

  /// No description provided for @excelRowClosedShifts.
  ///
  /// In en, this message translates to:
  /// **'Closed Shifts'**
  String get excelRowClosedShifts;

  /// No description provided for @excelRowOpenShifts.
  ///
  /// In en, this message translates to:
  /// **'Open Shifts'**
  String get excelRowOpenShifts;

  /// No description provided for @excelRowTotalTrips.
  ///
  /// In en, this message translates to:
  /// **'Total Trips'**
  String get excelRowTotalTrips;

  /// No description provided for @excelRowTotalDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'Total Distance (km)'**
  String get excelRowTotalDistanceKm;

  /// No description provided for @excelRowTotalHoursWorked.
  ///
  /// In en, this message translates to:
  /// **'Total Hours Worked'**
  String get excelRowTotalHoursWorked;

  /// No description provided for @excelRowRevenuePerKm.
  ///
  /// In en, this message translates to:
  /// **'Revenue / km'**
  String get excelRowRevenuePerKm;

  /// No description provided for @excelRowCostPerKm.
  ///
  /// In en, this message translates to:
  /// **'Cost / km'**
  String get excelRowCostPerKm;

  /// No description provided for @excelRowNetProfitPerKm.
  ///
  /// In en, this message translates to:
  /// **'Net Profit / km'**
  String get excelRowNetProfitPerKm;

  /// No description provided for @excelRowNetProfitPerHr.
  ///
  /// In en, this message translates to:
  /// **'Net Profit / hr'**
  String get excelRowNetProfitPerHr;

  /// No description provided for @excelRowAvgFuelEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Avg Fuel Efficiency (km/{unit})'**
  String excelRowAvgFuelEfficiency(String unit);

  /// No description provided for @excelSecExpensesByCategory.
  ///
  /// In en, this message translates to:
  /// **'Expenses by Category'**
  String get excelSecExpensesByCategory;

  /// No description provided for @excelColCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get excelColCategory;

  /// No description provided for @excelColEntriesCount.
  ///
  /// In en, this message translates to:
  /// **'Entries Count'**
  String get excelColEntriesCount;

  /// No description provided for @excelColTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get excelColTotalAmount;

  /// No description provided for @excelColPercentTotal.
  ///
  /// In en, this message translates to:
  /// **'% of Total Expenses'**
  String get excelColPercentTotal;

  /// No description provided for @excelEmptyExpenses.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded in selected period'**
  String get excelEmptyExpenses;

  /// No description provided for @excelSecExpensesByPayer.
  ///
  /// In en, this message translates to:
  /// **'Expenses by Payer (Paid By)'**
  String get excelSecExpensesByPayer;

  /// No description provided for @excelColPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid By'**
  String get excelColPaidBy;

  /// No description provided for @excelEmptyShifts.
  ///
  /// In en, this message translates to:
  /// **'No shifts recorded in selected period'**
  String get excelEmptyShifts;

  /// No description provided for @excelEmptyFuel.
  ///
  /// In en, this message translates to:
  /// **'No fuel logs recorded in selected period'**
  String get excelEmptyFuel;

  /// No description provided for @excelTotalRow.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get excelTotalRow;

  /// No description provided for @excelTotalAvgRow.
  ///
  /// In en, this message translates to:
  /// **'TOTAL / AVG'**
  String get excelTotalAvgRow;

  /// No description provided for @excelColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get excelColDate;

  /// No description provided for @excelColStartTime.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get excelColStartTime;

  /// No description provided for @excelColEndTime.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get excelColEndTime;

  /// No description provided for @excelColDurationHours.
  ///
  /// In en, this message translates to:
  /// **'Duration (h)'**
  String get excelColDurationHours;

  /// No description provided for @excelColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get excelColStatus;

  /// No description provided for @excelColPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get excelColPlatform;

  /// No description provided for @excelColStartOdometer.
  ///
  /// In en, this message translates to:
  /// **'Start Odometer (km)'**
  String get excelColStartOdometer;

  /// No description provided for @excelColEndOdometer.
  ///
  /// In en, this message translates to:
  /// **'End Odometer (km)'**
  String get excelColEndOdometer;

  /// No description provided for @excelColDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'Distance (km)'**
  String get excelColDistanceKm;

  /// No description provided for @excelColTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get excelColTrips;

  /// No description provided for @excelColGrossFares.
  ///
  /// In en, this message translates to:
  /// **'Gross Fares'**
  String get excelColGrossFares;

  /// No description provided for @excelColCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get excelColCash;

  /// No description provided for @excelColDigital.
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get excelColDigital;

  /// No description provided for @excelColTips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get excelColTips;

  /// No description provided for @excelColTotalRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Revenue'**
  String get excelColTotalRevenue;

  /// No description provided for @excelColLinkedExpenses.
  ///
  /// In en, this message translates to:
  /// **'Linked Expenses'**
  String get excelColLinkedExpenses;

  /// No description provided for @excelColShiftNet.
  ///
  /// In en, this message translates to:
  /// **'Shift Net'**
  String get excelColShiftNet;

  /// No description provided for @excelColNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get excelColNotes;

  /// No description provided for @excelStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get excelStatusOpen;

  /// No description provided for @excelStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get excelStatusClosed;

  /// No description provided for @excelColDateTime.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get excelColDateTime;

  /// No description provided for @excelColOdometerKm.
  ///
  /// In en, this message translates to:
  /// **'Odometer (km)'**
  String get excelColOdometerKm;

  /// No description provided for @excelColDistanceSincePrev.
  ///
  /// In en, this message translates to:
  /// **'Distance Since Prev (km)'**
  String get excelColDistanceSincePrev;

  /// No description provided for @excelColQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity ({unit})'**
  String excelColQuantity(String unit);

  /// No description provided for @excelColUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get excelColUnitPrice;

  /// No description provided for @excelColTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total Cost'**
  String get excelColTotalCost;

  /// No description provided for @excelColFullTank.
  ///
  /// In en, this message translates to:
  /// **'Full Tank'**
  String get excelColFullTank;

  /// No description provided for @excelColEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Efficiency (km/{unit})'**
  String excelColEfficiency(String unit);

  /// No description provided for @excelColStationVendor.
  ///
  /// In en, this message translates to:
  /// **'Station / Vendor'**
  String get excelColStationVendor;

  /// No description provided for @excelColAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get excelColAmount;

  /// No description provided for @excelColLinkedShiftDate.
  ///
  /// In en, this message translates to:
  /// **'Linked Shift Date'**
  String get excelColLinkedShiftDate;

  /// No description provided for @excelColVendorStation.
  ///
  /// In en, this message translates to:
  /// **'Vendor / Station'**
  String get excelColVendorStation;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsSavedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Vehicle settings saved.'**
  String get settingsSavedSnackbar;

  /// No description provided for @settingsSaveErrorSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Could not save settings: {error}'**
  String settingsSaveErrorSnackbar(String error);

  /// No description provided for @settingsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading settings: {error}'**
  String settingsLoadError(String error);

  /// No description provided for @settingsVehicleSection.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Profile'**
  String get settingsVehicleSection;

  /// No description provided for @settingsVehicleNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Name'**
  String get settingsVehicleNameLabel;

  /// No description provided for @settingsVehicleNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Chevrolet Spark GT'**
  String get settingsVehicleNameHint;

  /// No description provided for @settingsVehicleNameError.
  ///
  /// In en, this message translates to:
  /// **'Vehicle name is required'**
  String get settingsVehicleNameError;

  /// No description provided for @settingsPlateLabel.
  ///
  /// In en, this message translates to:
  /// **'License Plate (optional)'**
  String get settingsPlateLabel;

  /// No description provided for @settingsOdometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Odometer'**
  String get settingsOdometerLabel;

  /// No description provided for @settingsOdometerError.
  ///
  /// In en, this message translates to:
  /// **'Enter >= 0'**
  String get settingsOdometerError;

  /// No description provided for @settingsDriverNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Driver Name'**
  String get settingsDriverNameLabel;

  /// No description provided for @settingsOwnerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner Name'**
  String get settingsOwnerNameLabel;

  /// No description provided for @settingsCurrencyUnitsSection.
  ///
  /// In en, this message translates to:
  /// **'Currency & Units'**
  String get settingsCurrencyUnitsSection;

  /// No description provided for @settingsCurrencyCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency Code'**
  String get settingsCurrencyCodeLabel;

  /// No description provided for @settingsCurrencyCodeHint.
  ///
  /// In en, this message translates to:
  /// **'COP, USD'**
  String get settingsCurrencyCodeHint;

  /// No description provided for @settingsCurrencySymbolLabel.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get settingsCurrencySymbolLabel;

  /// No description provided for @settingsFuelUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Fuel Unit'**
  String get settingsFuelUnitLabel;

  /// No description provided for @settingsSplitSection.
  ///
  /// In en, this message translates to:
  /// **'Settlement Split Rule'**
  String get settingsSplitSection;

  /// No description provided for @settingsQuotaLabel.
  ///
  /// In en, this message translates to:
  /// **'Fixed Daily Quota per Active Shift'**
  String get settingsQuotaLabel;

  /// No description provided for @settingsQuotaError.
  ///
  /// In en, this message translates to:
  /// **'Enter valid quota >= 0'**
  String get settingsQuotaError;

  /// No description provided for @settingsOwnerShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner Share (%)'**
  String get settingsOwnerShareLabel;

  /// No description provided for @settingsDriverShareHelper.
  ///
  /// In en, this message translates to:
  /// **'Driver share: {percent}%'**
  String settingsDriverShareHelper(String percent);

  /// No description provided for @settingsPercentRangeError.
  ///
  /// In en, this message translates to:
  /// **'Enter percentage between 0 and 100'**
  String get settingsPercentRangeError;

  /// No description provided for @settingsSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get settingsSaveButton;

  /// No description provided for @settingsAppPreferencesSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Language'**
  String get settingsAppPreferencesSection;

  /// No description provided for @settingsThemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeLabel;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageLabel;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get settingsLanguageSpanish;

  /// No description provided for @settingsDataBackupSection.
  ///
  /// In en, this message translates to:
  /// **'Data & Backup'**
  String get settingsDataBackupSection;

  /// No description provided for @settingsLastBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Last backup'**
  String get settingsLastBackupLabel;

  /// No description provided for @settingsLastBackupNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get settingsLastBackupNever;

  /// No description provided for @settingsLocalRecordsSummary.
  ///
  /// In en, this message translates to:
  /// **'{shifts} shifts · {expenses} expenses stored locally'**
  String settingsLocalRecordsSummary(int shifts, int expenses);

  /// No description provided for @settingsCreateBackupButton.
  ///
  /// In en, this message translates to:
  /// **'Create Backup (.json)'**
  String get settingsCreateBackupButton;

  /// No description provided for @settingsRestoreBackupButton.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup (.json)'**
  String get settingsRestoreBackupButton;

  /// No description provided for @settingsRestorePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup?'**
  String get settingsRestorePreviewTitle;

  /// No description provided for @settingsRestorePreviewWarning.
  ///
  /// In en, this message translates to:
  /// **'Restoring replaces all current local vehicle, shift, and expense records. This cannot be undone.'**
  String get settingsRestorePreviewWarning;

  /// No description provided for @settingsRestorePreviewDate.
  ///
  /// In en, this message translates to:
  /// **'Backup date: {date}'**
  String settingsRestorePreviewDate(String date);

  /// No description provided for @settingsRestorePreviewVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle: {vehicle}'**
  String settingsRestorePreviewVehicle(String vehicle);

  /// No description provided for @settingsRestorePreviewCounts.
  ///
  /// In en, this message translates to:
  /// **'Records: {shifts} shifts · {expenses} expenses'**
  String settingsRestorePreviewCounts(int shifts, int expenses);

  /// No description provided for @settingsRestoreConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Restore Records'**
  String get settingsRestoreConfirmButton;

  /// No description provided for @settingsBackupCreatedShared.
  ///
  /// In en, this message translates to:
  /// **'Backup shared: {fileName}'**
  String settingsBackupCreatedShared(String fileName);

  /// No description provided for @settingsBackupCreatedSaved.
  ///
  /// In en, this message translates to:
  /// **'Backup saved: {fileName}'**
  String settingsBackupCreatedSaved(String fileName);

  /// No description provided for @settingsBackupSavedAt.
  ///
  /// In en, this message translates to:
  /// **'Backup saved at {path}'**
  String settingsBackupSavedAt(String path);

  /// No description provided for @settingsBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String settingsBackupFailed(String error);

  /// No description provided for @settingsRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Restored {shifts} shifts and {expenses} expenses.'**
  String settingsRestoreSuccess(int shifts, int expenses);

  /// No description provided for @settingsRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String settingsRestoreFailed(String error);

  /// No description provided for @backupErrorInvalidJson.
  ///
  /// In en, this message translates to:
  /// **'Selected file is not valid JSON.'**
  String get backupErrorInvalidJson;

  /// No description provided for @backupErrorUnsupportedVersion.
  ///
  /// In en, this message translates to:
  /// **'Unsupported backup format version.'**
  String get backupErrorUnsupportedVersion;

  /// No description provided for @backupErrorWrongAppId.
  ///
  /// In en, this message translates to:
  /// **'This file does not belong to RodaSaldo.'**
  String get backupErrorWrongAppId;

  /// No description provided for @backupErrorCorruptData.
  ///
  /// In en, this message translates to:
  /// **'Backup file is missing required fields or has invalid data.'**
  String get backupErrorCorruptData;

  /// No description provided for @backupErrorBrokenLinks.
  ///
  /// In en, this message translates to:
  /// **'Backup contains shifts or expenses linked to missing records.'**
  String get backupErrorBrokenLinks;

  /// No description provided for @settingsAppVersion.
  ///
  /// In en, this message translates to:
  /// **'RodaSaldo v{version} (Build {buildNumber})'**
  String settingsAppVersion(String version, String buildNumber);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
