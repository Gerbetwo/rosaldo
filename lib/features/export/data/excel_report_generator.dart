import 'dart:typed_data';

import 'package:excel/excel.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../settings/domain/vehicle_profile.dart';
import '../domain/export_labels.dart';
import '../domain/export_report_data.dart';

/// Pure-Dart 4-sheet `.xlsx` workbook generator with numeric cell fidelity.
abstract final class ExcelReportGenerator {
  static const String summarySheetName = 'Summary';
  static const String shiftsSheetName = 'Shifts';
  static const String fuelLogSheetName = 'Fuel Log';
  static const String allExpensesSheetName = 'All Expenses';

  static final CellStyle _titleStyle = CellStyle(
    bold: true,
    fontSize: 14,
    fontColorHex: ExcelColor.white,
    backgroundColorHex: ExcelColor.teal700,
    verticalAlign: VerticalAlign.Center,
  );

  static final CellStyle _sectionStyle = CellStyle(
    bold: true,
    fontSize: 11,
    fontColorHex: ExcelColor.teal900,
    backgroundColorHex: ExcelColor.teal50,
  );

  static final CellStyle _headerStyle = CellStyle(
    bold: true,
    fontColorHex: ExcelColor.white,
    backgroundColorHex: ExcelColor.blueGrey800,
    horizontalAlign: HorizontalAlign.Center,
    verticalAlign: VerticalAlign.Center,
  );

  static final CellStyle _totalLabelStyle = CellStyle(
    bold: true,
    backgroundColorHex: ExcelColor.grey200,
  );

  static final CellStyle _labelBoldStyle = CellStyle(bold: true);

  /// Generates a complete `.xlsx` binary workbook from [data].
  static Uint8List generate(
    ExportReportData data, {
    ExportReportLabels labels = const ExportReportLabels.english(),
  }) {
    final excel = Excel.createExcel();

    final summarySheet = excel[labels.sheetSummary];
    final shiftsSheet = excel[labels.sheetShifts];
    final fuelLogSheet = excel[labels.sheetFuelLog];
    final allExpensesSheet = excel[labels.sheetAllExpenses];

    excel.delete('Sheet1');
    excel.setDefaultSheet(labels.sheetSummary);

    _buildSummarySheet(summarySheet, data, labels);
    _buildShiftsSheet(shiftsSheet, data, labels);
    _buildFuelLogSheet(fuelLogSheet, data, labels);
    _buildAllExpensesSheet(allExpensesSheet, data, labels);

    final encoded = excel.encode();
    if (encoded == null) {
      throw StateError('Failed to encode Excel workbook bytes.');
    }
    return Uint8List.fromList(encoded);
  }

  static void _buildSummarySheet(
    Sheet sheet,
    ExportReportData data,
    ExportReportLabels labels,
  ) {
    final profile = data.profile;
    final metrics = data.metrics;
    final code = profile.currencyCode;
    final unit = profile.fuelUnit.sqlValue;
    var row = 0;

    // Title Banner
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.bannerTitle),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _titleStyle);
    sheet.setRowHeight(0, 26);

    // Metadata block
    final splitDescription = switch (profile.splitMode) {
      SplitMode.percentageNet => labels.splitNetOfProfit(
        _formatPercent(profile.ownerShareBps),
      ),
      SplitMode.percentageGross => labels.splitGrossOfRevenue(
        _formatPercent(profile.ownerShareBps),
      ),
      SplitMode.fixedDailyQuota => labels.splitFixedDailyQuota(
        CurrencyFormatter.formatAmount(
          profile.fixedDailyQuotaMinor,
          currencyCode: code,
          symbol: profile.currencySymbol,
        ),
      ),
    };

    final metadataRows = <(String, String)>[
      (labels.metaVehicle, profile.name),
      (labels.metaPlate, profile.plate ?? '—'),
      (labels.metaDriver, profile.driverName),
      (labels.metaOwner, profile.ownerName),
      (labels.metaPeriod, labels.formatDateRange(data.dateRange)),
      (
        labels.metaGeneratedAt,
        '${DateHelpers.formatIsoDate(data.generatedAt)} ${DateHelpers.formatTime24(data.generatedAt)}',
      ),
      (
        labels.metaCurrency,
        '${profile.currencyCode} (${profile.currencySymbol})',
      ),
      (
        labels.metaFuelUnit,
        '${labels.fuelUnitLabel(profile.fuelUnit)} ($unit)',
      ),
      (labels.metaSplitRule, splitDescription),
    ];

    for (final (String key, String value) in metadataRows) {
      _writeStyledRow(
        sheet,
        row++,
        <CellValue?>[TextCellValue(key), TextCellValue(value)],
        styleAt: (int col, CellValue? _) =>
            col == 0 ? _labelBoldStyle : CellStyle(),
      );
    }

    row++; // Blank spacer row

    // Profitability & Settlement Table
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.secProfitability),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.colMetric),
      TextCellValue(labels.colValue),
    ], defaultStyle: _headerStyle);

    final pnlRows = <(String, CellValue, NumFormat?, bool)>[
      (
        labels.rowGrossFares,
        _moneyCell(data.totalGrossFaresMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowTips,
        _moneyCell(data.totalTipsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowTotalGrossRevenue,
        _moneyCell(metrics.totalGrossRevenueMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        labels.rowCashEarnings,
        _moneyCell(data.totalCashEarningsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowDigitalEarnings,
        _moneyCell(data.totalDigitalEarningsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowFuelCost,
        _moneyCell(metrics.totalFuelCostMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowNonFuelExpenses,
        _moneyCell(metrics.totalNonFuelExpensesMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        labels.rowTotalExpenses,
        _moneyCell(metrics.totalExpensesMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        labels.rowNetProfit,
        _moneyCell(metrics.netProfitMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        labels.rowProfitMargin,
        metrics.profitMarginPercent != null
            ? DoubleCellValue(_round2(metrics.profitMarginPercent!))
            : TextCellValue(labels.notAvailable),
        metrics.profitMarginPercent != null ? NumFormat.standard_2 : null,
        false,
      ),
      (
        labels.ownerShareLabel(profile.ownerName),
        _moneyCell(metrics.ownerShareMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        labels.driverShareLabel(profile.driverName),
        _moneyCell(metrics.driverShareMinor, code),
        _moneyNumFormat(code),
        true,
      ),
    ];

    for (final (String label, CellValue val, NumFormat? fmt, bool highlight)
        in pnlRows) {
      _writeStyledRow(
        sheet,
        row++,
        <CellValue?>[TextCellValue(label), val],
        styleAt: (int col, CellValue? cellVal) {
          if (highlight) {
            return CellStyle(
              bold: true,
              backgroundColorHex: ExcelColor.grey100,
              horizontalAlign: col == 1
                  ? HorizontalAlign.Right
                  : HorizontalAlign.Left,
              numberFormat: col == 1
                  ? (fmt ?? NumFormat.defaultFor(cellVal))
                  : NumFormat.standard_0,
            );
          }
          return CellStyle(
            horizontalAlign: col == 1
                ? HorizontalAlign.Right
                : HorizontalAlign.Left,
            numberFormat: col == 1
                ? (fmt ?? NumFormat.defaultFor(cellVal))
                : NumFormat.standard_0,
          );
        },
      );
    }

    row++; // Blank spacer row

    // Operational KPIs Table
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.secOperationalKpis),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.colKpi),
      TextCellValue(labels.colValue),
    ], defaultStyle: _headerStyle);

    final kpiRows = <(String, CellValue, NumFormat?)>[
      (
        labels.rowClosedShifts,
        IntCellValue(data.closedShiftsCount),
        NumFormat.standard_1,
      ),
      (
        labels.rowOpenShifts,
        IntCellValue(data.openShiftsCount),
        NumFormat.standard_1,
      ),
      (
        labels.rowTotalTrips,
        IntCellValue(data.totalTripsCount),
        NumFormat.standard_1,
      ),
      (
        labels.rowTotalDistanceKm,
        IntCellValue(metrics.totalDistanceKm),
        NumFormat.standard_3,
      ),
      (
        labels.rowTotalHoursWorked,
        DoubleCellValue(_round2(metrics.totalHoursWorked)),
        NumFormat.standard_2,
      ),
      (
        labels.rowRevenuePerKm,
        _rateCell(metrics.revenuePerKm, code) ??
            TextCellValue(labels.notAvailable),
        metrics.revenuePerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        labels.rowCostPerKm,
        _rateCell(metrics.costPerKm, code) ??
            TextCellValue(labels.notAvailable),
        metrics.costPerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        labels.rowNetProfitPerKm,
        _rateCell(metrics.netProfitPerKm, code) ??
            TextCellValue(labels.notAvailable),
        metrics.netProfitPerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        labels.rowNetProfitPerHr,
        _rateCell(metrics.netProfitPerHour, code) ??
            TextCellValue(labels.notAvailable),
        metrics.netProfitPerHour != null ? NumFormat.standard_4 : null,
      ),
      (
        labels.avgFuelEfficiencyLabel(unit),
        metrics.kmPerFuelUnit != null
            ? DoubleCellValue(_round2(metrics.kmPerFuelUnit!))
            : TextCellValue(labels.notAvailable),
        metrics.kmPerFuelUnit != null ? NumFormat.standard_2 : null,
      ),
    ];

    for (final (String label, CellValue val, NumFormat? fmt) in kpiRows) {
      _writeStyledRow(
        sheet,
        row++,
        <CellValue?>[TextCellValue(label), val],
        styleAt: (int col, CellValue? cellVal) => CellStyle(
          horizontalAlign: col == 1
              ? HorizontalAlign.Right
              : HorizontalAlign.Left,
          numberFormat: col == 1
              ? (fmt ?? NumFormat.defaultFor(cellVal))
              : NumFormat.standard_0,
        ),
      );
    }

    row++; // Blank spacer row

    // Expenses by Category Table
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.secExpensesByCategory),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.colCategory),
      TextCellValue(labels.colEntriesCount),
      TextCellValue(labels.colTotalAmount),
      TextCellValue(labels.colPercentTotal),
    ], defaultStyle: _headerStyle);

    if (data.categoryBreakdown.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue(labels.emptyExpenses),
      ]);
    } else {
      for (final item in data.categoryBreakdown) {
        _writeStyledRow(
          sheet,
          row++,
          <CellValue?>[
            TextCellValue(labels.categoryLabel(item.category)),
            IntCellValue(item.count),
            _moneyCell(item.totalAmountMinor, code),
            DoubleCellValue(_round2(item.percentOfTotalExpenses)),
          ],
          styleAt: (int col, CellValue? cellVal) => CellStyle(
            horizontalAlign: col > 0
                ? HorizontalAlign.Right
                : HorizontalAlign.Left,
            numberFormat: switch (col) {
              1 => NumFormat.standard_1,
              2 => _moneyNumFormat(code),
              3 => NumFormat.standard_2,
              _ => NumFormat.defaultFor(cellVal),
            },
          ),
        );
      }
    }

    row++; // Blank spacer row

    // Expenses by Payer (Paid By) Table
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.secExpensesByPayer),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue(labels.colPaidBy),
      TextCellValue(labels.colEntriesCount),
      TextCellValue(labels.colTotalAmount),
    ], defaultStyle: _headerStyle);

    for (final paid in data.paidByBreakdown) {
      _writeStyledRow(
        sheet,
        row++,
        <CellValue?>[
          TextCellValue(labels.paidByLabel(paid.paidBy)),
          IntCellValue(paid.count),
          _moneyCell(paid.totalAmountMinor, code),
        ],
        styleAt: (int col, CellValue? cellVal) => CellStyle(
          horizontalAlign: col > 0
              ? HorizontalAlign.Right
              : HorizontalAlign.Left,
          numberFormat: switch (col) {
            1 => NumFormat.standard_1,
            2 => _moneyNumFormat(code),
            _ => NumFormat.defaultFor(cellVal),
          },
        ),
      );
    }

    sheet.setColumnWidth(0, 34);
    sheet.setColumnWidth(1, 22);
    sheet.setColumnWidth(2, 20);
    sheet.setColumnWidth(3, 22);
  }

  static void _buildShiftsSheet(
    Sheet sheet,
    ExportReportData data,
    ExportReportLabels labels,
  ) {
    final code = data.profile.currencyCode;
    var row = 0;

    final headers = <String>[
      labels.colDate,
      labels.colStartTime,
      labels.colEndTime,
      labels.colDurationHours,
      labels.colStatus,
      labels.colPlatform,
      labels.colStartOdometer,
      labels.colEndOdometer,
      labels.colDistanceKm,
      labels.colTrips,
      labels.colGrossFares,
      labels.colCash,
      labels.colDigital,
      labels.colTips,
      labels.colTotalRevenue,
      labels.colLinkedExpenses,
      labels.colShiftNet,
      labels.colNotes,
    ];

    _writeStyledRow(
      sheet,
      row++,
      headers.map(TextCellValue.new).toList(),
      defaultStyle: _headerStyle,
    );

    var sumDurationHours = 0.0;
    var sumDistanceKm = 0;
    var sumTrips = 0;
    var sumGrossFaresMinor = 0;
    var sumCashMinor = 0;
    var sumDigitalMinor = 0;
    var sumTipsMinor = 0;
    var sumRevenueMinor = 0;
    var sumLinkedExpensesMinor = 0;
    var sumShiftNetMinor = 0;

    if (data.shifts.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue(labels.emptyShifts),
      ]);
    } else {
      for (final item in data.shifts) {
        final shift = item.shift;
        final durationHours = shift.isClosed
            ? shift.duration.inMinutes / 60.0
            : 0.0;
        sumDurationHours += durationHours;
        sumDistanceKm += shift.distanceKm;
        sumTrips += shift.tripsCount ?? 0;
        sumGrossFaresMinor += shift.grossEarningsMinor;
        sumCashMinor += shift.cashEarningsMinor;
        sumDigitalMinor += shift.digitalEarningsMinor;
        sumTipsMinor += shift.tipsMinor;
        sumRevenueMinor += shift.totalRevenueMinor;
        sumLinkedExpensesMinor += item.linkedExpensesMinor;
        sumShiftNetMinor += item.shiftNetMinor;

        _writeStyledRow(
          sheet,
          row++,
          <CellValue?>[
            TextCellValue(DateHelpers.formatIsoDate(shift.startedAt)),
            TextCellValue(DateHelpers.formatTime24(shift.startedAt)),
            TextCellValue(
              shift.endedAt != null
                  ? DateHelpers.formatTime24(shift.endedAt!)
                  : labels.statusOpen,
            ),
            DoubleCellValue(_round2(durationHours)),
            TextCellValue(
              shift.isOpen ? labels.statusOpen : labels.statusClosed,
            ),
            TextCellValue(shift.platform),
            IntCellValue(shift.startOdometerKm),
            shift.endOdometerKm != null
                ? IntCellValue(shift.endOdometerKm!)
                : null,
            IntCellValue(shift.distanceKm),
            shift.tripsCount != null ? IntCellValue(shift.tripsCount!) : null,
            _moneyCell(shift.grossEarningsMinor, code),
            _moneyCell(shift.cashEarningsMinor, code),
            _moneyCell(shift.digitalEarningsMinor, code),
            _moneyCell(shift.tipsMinor, code),
            _moneyCell(shift.totalRevenueMinor, code),
            _moneyCell(item.linkedExpensesMinor, code),
            _moneyCell(item.shiftNetMinor, code),
            TextCellValue(shift.notes ?? ''),
          ],
          styleAt: (int col, CellValue? val) => _tableCellStyle(
            col: col,
            value: val,
            currencyCols: const <int>{10, 11, 12, 13, 14, 15, 16},
            currencyCode: code,
          ),
        );
      }
    }

    // Bold TOTAL row
    _writeStyledRow(
      sheet,
      row,
      <CellValue?>[
        TextCellValue(labels.totalRow),
        null,
        null,
        DoubleCellValue(_round2(sumDurationHours)),
        null,
        null,
        null,
        null,
        IntCellValue(sumDistanceKm),
        IntCellValue(sumTrips),
        _moneyCell(sumGrossFaresMinor, code),
        _moneyCell(sumCashMinor, code),
        _moneyCell(sumDigitalMinor, code),
        _moneyCell(sumTipsMinor, code),
        _moneyCell(sumRevenueMinor, code),
        _moneyCell(sumLinkedExpensesMinor, code),
        _moneyCell(sumShiftNetMinor, code),
        null,
      ],
      styleAt: (int col, CellValue? val) => _totalRowStyle(
        col: col,
        value: val,
        currencyCols: const <int>{10, 11, 12, 13, 14, 15, 16},
        currencyCode: code,
      ),
    );

    const widths = <double>[
      13,
      11,
      11,
      13,
      10,
      12,
      19,
      18,
      14,
      9,
      14,
      14,
      14,
      12,
      15,
      16,
      14,
      26,
    ];
    for (var c = 0; c < widths.length; c++) {
      sheet.setColumnWidth(c, widths[c]);
    }
  }

  static void _buildFuelLogSheet(
    Sheet sheet,
    ExportReportData data,
    ExportReportLabels labels,
  ) {
    final code = data.profile.currencyCode;
    final unit = data.profile.fuelUnit.sqlValue;
    var row = 0;

    final headers = <String>[
      labels.colDateTime,
      labels.colOdometerKm,
      labels.colDistanceSincePrev,
      labels.quantityColumnLabel(unit),
      labels.colUnitPrice,
      labels.colTotalCost,
      labels.colFullTank,
      labels.efficiencyColumnLabel(unit),
      labels.colPaidBy,
      labels.colStationVendor,
      labels.colNotes,
    ];

    _writeStyledRow(
      sheet,
      row++,
      headers.map(TextCellValue.new).toList(),
      defaultStyle: _headerStyle,
    );

    var sumDeltaKm = 0;
    var sumFuelMilliUnits = 0;
    var sumFuelCostMinor = 0;

    if (data.fuelLogs.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue(labels.emptyFuel),
      ]);
    } else {
      for (final item in data.fuelLogs) {
        final expense = item.expense;
        sumDeltaKm += item.distanceSincePrevKm ?? 0;
        sumFuelMilliUnits += expense.fuelQuantityMilliUnits ?? 0;
        sumFuelCostMinor += expense.amountMinor;

        _writeStyledRow(
          sheet,
          row++,
          <CellValue?>[
            TextCellValue(
              '${DateHelpers.formatIsoDate(expense.occurredAt)} ${DateHelpers.formatTime24(expense.occurredAt)}',
            ),
            expense.odometerKm != null
                ? IntCellValue(expense.odometerKm!)
                : null,
            item.distanceSincePrevKm != null
                ? IntCellValue(item.distanceSincePrevKm!)
                : null,
            expense.fuelQuantityMilliUnits != null
                ? DoubleCellValue(expense.fuelQuantityMilliUnits! / 1000.0)
                : null,
            expense.fuelUnitPriceMinor != null
                ? _moneyCell(expense.fuelUnitPriceMinor!, code)
                : null,
            _moneyCell(expense.amountMinor, code),
            TextCellValue(
              expense.isFullTank ? labels.yesLabel : labels.noLabel,
            ),
            item.kmPerFuelUnit != null
                ? DoubleCellValue(_round2(item.kmPerFuelUnit!))
                : null,
            TextCellValue(labels.paidByLabel(expense.paidBy)),
            TextCellValue(expense.stationOrVendor ?? ''),
            TextCellValue(expense.notes ?? ''),
          ],
          styleAt: (int col, CellValue? val) => _tableCellStyle(
            col: col,
            value: val,
            currencyCols: const <int>{4, 5},
            currencyCode: code,
          ),
        );
      }
    }

    final avgUnitPriceRate = sumFuelMilliUnits > 0
        ? sumFuelCostMinor / (sumFuelMilliUnits / 1000.0)
        : null;

    _writeStyledRow(
      sheet,
      row,
      <CellValue?>[
        TextCellValue(labels.totalAvgRow),
        null,
        IntCellValue(sumDeltaKm),
        DoubleCellValue(sumFuelMilliUnits / 1000.0),
        _rateCell(avgUnitPriceRate, code),
        _moneyCell(sumFuelCostMinor, code),
        null,
        data.metrics.kmPerFuelUnit != null
            ? DoubleCellValue(_round2(data.metrics.kmPerFuelUnit!))
            : null,
        null,
        null,
        null,
      ],
      styleAt: (int col, CellValue? val) => _totalRowStyle(
        col: col,
        value: val,
        currencyCols: const <int>{4, 5},
        currencyCode: code,
      ),
    );

    const widths = <double>[18, 15, 23, 15, 14, 14, 11, 20, 12, 20, 26];
    for (var c = 0; c < widths.length; c++) {
      sheet.setColumnWidth(c, widths[c]);
    }
  }

  static void _buildAllExpensesSheet(
    Sheet sheet,
    ExportReportData data,
    ExportReportLabels labels,
  ) {
    final code = data.profile.currencyCode;
    var row = 0;

    final headers = <String>[
      labels.colDateTime,
      labels.colCategory,
      labels.colAmount,
      labels.colPaidBy,
      labels.colOdometerKm,
      labels.colLinkedShiftDate,
      labels.colVendorStation,
      labels.colNotes,
    ];

    _writeStyledRow(
      sheet,
      row++,
      headers.map(TextCellValue.new).toList(),
      defaultStyle: _headerStyle,
    );

    if (data.expenses.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue(labels.emptyExpenses),
      ]);
    } else {
      for (final item in data.expenses) {
        final expense = item.expense;
        _writeStyledRow(
          sheet,
          row++,
          <CellValue?>[
            TextCellValue(
              '${DateHelpers.formatIsoDate(expense.occurredAt)} ${DateHelpers.formatTime24(expense.occurredAt)}',
            ),
            TextCellValue(labels.categoryLabel(expense.category)),
            _moneyCell(expense.amountMinor, code),
            TextCellValue(labels.paidByLabel(expense.paidBy)),
            expense.odometerKm != null
                ? IntCellValue(expense.odometerKm!)
                : null,
            TextCellValue(
              item.linkedShiftDate != null
                  ? DateHelpers.formatIsoDate(item.linkedShiftDate!)
                  : '',
            ),
            TextCellValue(expense.stationOrVendor ?? ''),
            TextCellValue(expense.notes ?? ''),
          ],
          styleAt: (int col, CellValue? val) => _tableCellStyle(
            col: col,
            value: val,
            currencyCols: const <int>{2},
            currencyCode: code,
          ),
        );
      }
    }

    _writeStyledRow(
      sheet,
      row,
      <CellValue?>[
        TextCellValue(labels.totalRow),
        IntCellValue(data.expenses.length),
        _moneyCell(data.metrics.totalExpensesMinor, code),
        null,
        null,
        null,
        null,
        null,
      ],
      styleAt: (int col, CellValue? val) => _totalRowStyle(
        col: col,
        value: val,
        currencyCols: const <int>{2},
        currencyCode: code,
      ),
    );

    const widths = <double>[18, 16, 15, 13, 15, 18, 22, 28];
    for (var c = 0; c < widths.length; c++) {
      sheet.setColumnWidth(c, widths[c]);
    }
  }

  static CellValue _moneyCell(int minorUnits, String currencyCode) {
    final decimals = CurrencyFormatter.decimalDigitsFor(currencyCode);
    if (decimals == 0) {
      return IntCellValue(minorUnits);
    }
    return DoubleCellValue(_round2(minorUnits / 100.0));
  }

  static CellValue? _rateCell(double? minorPerUnit, String currencyCode) {
    if (minorPerUnit == null) {
      return null;
    }
    final decimals = CurrencyFormatter.decimalDigitsFor(currencyCode);
    final divisor = decimals == 0 ? 1.0 : 100.0;
    return DoubleCellValue(_round2(minorPerUnit / divisor));
  }

  static NumFormat _moneyNumFormat(String currencyCode) {
    return CurrencyFormatter.decimalDigitsFor(currencyCode) == 0
        ? NumFormat.standard_3
        : NumFormat.standard_4;
  }

  static CellStyle _tableCellStyle({
    required int col,
    required CellValue? value,
    required Set<int> currencyCols,
    required String currencyCode,
  }) {
    final isNumeric = value is IntCellValue || value is DoubleCellValue;
    return CellStyle(
      horizontalAlign: isNumeric ? HorizontalAlign.Right : HorizontalAlign.Left,
      numberFormat: currencyCols.contains(col) && isNumeric
          ? _moneyNumFormat(currencyCode)
          : NumFormat.defaultFor(value),
    );
  }

  static CellStyle _totalRowStyle({
    required int col,
    required CellValue? value,
    required Set<int> currencyCols,
    required String currencyCode,
  }) {
    if (value == null) {
      return _totalLabelStyle;
    }
    final isNumeric = value is IntCellValue || value is DoubleCellValue;
    return CellStyle(
      bold: true,
      backgroundColorHex: ExcelColor.grey200,
      horizontalAlign: isNumeric ? HorizontalAlign.Right : HorizontalAlign.Left,
      numberFormat: currencyCols.contains(col) && isNumeric
          ? _moneyNumFormat(currencyCode)
          : NumFormat.defaultFor(value),
    );
  }

  static void _writeStyledRow(
    Sheet sheet,
    int rowIndex,
    List<CellValue?> values, {
    CellStyle? defaultStyle,
    CellStyle Function(int colIndex, CellValue? value)? styleAt,
  }) {
    for (var col = 0; col < values.length; col++) {
      final value = values[col];
      final style =
          styleAt?.call(col, value) ??
          defaultStyle ??
          CellStyle(numberFormat: NumFormat.defaultFor(value));
      sheet.updateCell(
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex),
        value,
        cellStyle: style,
      );
    }
  }

  static double _round2(double value) => (value * 100).round() / 100.0;

  static String _formatPercent(int bps) {
    final pct = bps / 100.0;
    return '${pct.toStringAsFixed(bps % 100 == 0 ? 0 : 1)}%';
  }
}
