import 'dart:typed_data';

import 'package:excel/excel.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_helpers.dart';
import '../../settings/domain/vehicle_profile.dart';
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
  static Uint8List generate(ExportReportData data) {
    final excel = Excel.createExcel();

    final summarySheet = excel[summarySheetName];
    final shiftsSheet = excel[shiftsSheetName];
    final fuelLogSheet = excel[fuelLogSheetName];
    final allExpensesSheet = excel[allExpensesSheetName];

    excel.delete('Sheet1');
    excel.setDefaultSheet(summarySheetName);

    _buildSummarySheet(summarySheet, data);
    _buildShiftsSheet(shiftsSheet, data);
    _buildFuelLogSheet(fuelLogSheet, data);
    _buildAllExpensesSheet(allExpensesSheet, data);

    final encoded = excel.encode();
    if (encoded == null) {
      throw StateError('Failed to encode Excel workbook bytes.');
    }
    return Uint8List.fromList(encoded);
  }

  static void _buildSummarySheet(Sheet sheet, ExportReportData data) {
    final profile = data.profile;
    final metrics = data.metrics;
    final code = profile.currencyCode;
    final unit = profile.fuelUnit.sqlValue;
    var row = 0;

    // Title Banner
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue('RodaSaldo — Financial & Accountability Report'),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _titleStyle);
    sheet.setRowHeight(0, 26);

    // Metadata block
    final splitDescription = switch (profile.splitMode) {
      SplitMode.percentageNet =>
        '${_formatPercent(profile.ownerShareBps)} of Net Profit',
      SplitMode.percentageGross =>
        '${_formatPercent(profile.ownerShareBps)} of Gross Revenue',
      SplitMode.fixedDailyQuota =>
        'Fixed Daily Quota (${CurrencyFormatter.formatAmount(profile.fixedDailyQuotaMinor, currencyCode: code, symbol: profile.currencySymbol)}/shift)',
    };

    final metadataRows = <(String, String)>[
      ('Vehicle', profile.name),
      ('Plate', profile.plate ?? '—'),
      ('Driver', profile.driverName),
      ('Owner', profile.ownerName),
      ('Report Period', data.dateRange.formatReadable()),
      (
        'Generated At',
        '${DateHelpers.formatIsoDate(data.generatedAt)} ${DateHelpers.formatTime24(data.generatedAt)}',
      ),
      ('Currency', '${profile.currencyCode} (${profile.currencySymbol})'),
      ('Fuel Unit', '${profile.fuelUnit.label} ($unit)'),
      ('Split Rule', splitDescription),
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
      TextCellValue('Profitability & Settlement'),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue('Metric'),
      TextCellValue('Value'),
    ], defaultStyle: _headerStyle);

    final pnlRows = <(String, CellValue, NumFormat?, bool)>[
      (
        'Gross Fares',
        _moneyCell(data.totalGrossFaresMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Tips',
        _moneyCell(data.totalTipsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Total Gross Revenue',
        _moneyCell(metrics.totalGrossRevenueMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        'Cash Earnings',
        _moneyCell(data.totalCashEarningsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Digital Earnings',
        _moneyCell(data.totalDigitalEarningsMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Fuel Cost',
        _moneyCell(metrics.totalFuelCostMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Non-Fuel Expenses',
        _moneyCell(metrics.totalNonFuelExpensesMinor, code),
        _moneyNumFormat(code),
        false,
      ),
      (
        'Total Expenses',
        _moneyCell(metrics.totalExpensesMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        'Net Profit',
        _moneyCell(metrics.netProfitMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        'Profit Margin (%)',
        metrics.profitMarginPercent != null
            ? DoubleCellValue(_round2(metrics.profitMarginPercent!))
            : TextCellValue('N/A'),
        metrics.profitMarginPercent != null ? NumFormat.standard_2 : null,
        false,
      ),
      (
        'Owner Share (${profile.ownerName})',
        _moneyCell(metrics.ownerShareMinor, code),
        _moneyNumFormat(code),
        true,
      ),
      (
        'Driver Share (${profile.driverName})',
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
      TextCellValue('Operational KPIs'),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue('KPI'),
      TextCellValue('Value'),
    ], defaultStyle: _headerStyle);

    final kpiRows = <(String, CellValue, NumFormat?)>[
      (
        'Closed Shifts',
        IntCellValue(data.closedShiftsCount),
        NumFormat.standard_1,
      ),
      ('Open Shifts', IntCellValue(data.openShiftsCount), NumFormat.standard_1),
      ('Total Trips', IntCellValue(data.totalTripsCount), NumFormat.standard_1),
      (
        'Total Distance (km)',
        IntCellValue(metrics.totalDistanceKm),
        NumFormat.standard_3,
      ),
      (
        'Total Hours Worked',
        DoubleCellValue(_round2(metrics.totalHoursWorked)),
        NumFormat.standard_2,
      ),
      (
        'Revenue / km',
        _rateCell(metrics.revenuePerKm, code) ?? TextCellValue('N/A'),
        metrics.revenuePerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        'Cost / km',
        _rateCell(metrics.costPerKm, code) ?? TextCellValue('N/A'),
        metrics.costPerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        'Net Profit / km',
        _rateCell(metrics.netProfitPerKm, code) ?? TextCellValue('N/A'),
        metrics.netProfitPerKm != null ? NumFormat.standard_4 : null,
      ),
      (
        'Net Profit / hr',
        _rateCell(metrics.netProfitPerHour, code) ?? TextCellValue('N/A'),
        metrics.netProfitPerHour != null ? NumFormat.standard_4 : null,
      ),
      (
        'Avg Fuel Efficiency (km/$unit)',
        metrics.kmPerFuelUnit != null
            ? DoubleCellValue(_round2(metrics.kmPerFuelUnit!))
            : TextCellValue('N/A'),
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
      TextCellValue('Expenses by Category'),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue('Category'),
      TextCellValue('Entries Count'),
      TextCellValue('Total Amount'),
      TextCellValue('% of Total Expenses'),
    ], defaultStyle: _headerStyle);

    if (data.categoryBreakdown.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue('No expenses recorded in selected period'),
      ]);
    } else {
      for (final item in data.categoryBreakdown) {
        _writeStyledRow(
          sheet,
          row++,
          <CellValue?>[
            TextCellValue(item.category.label),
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
      TextCellValue('Expenses by Payer (Paid By)'),
      TextCellValue(''),
      TextCellValue(''),
    ], defaultStyle: _sectionStyle);
    _writeStyledRow(sheet, row++, <CellValue?>[
      TextCellValue('Paid By'),
      TextCellValue('Entries Count'),
      TextCellValue('Total Amount'),
    ], defaultStyle: _headerStyle);

    for (final paid in data.paidByBreakdown) {
      _writeStyledRow(
        sheet,
        row++,
        <CellValue?>[
          TextCellValue(paid.paidBy.label),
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

  static void _buildShiftsSheet(Sheet sheet, ExportReportData data) {
    final code = data.profile.currencyCode;
    var row = 0;

    final headers = <String>[
      'Date',
      'Start Time',
      'End Time',
      'Duration (h)',
      'Status',
      'Platform',
      'Start Odometer (km)',
      'End Odometer (km)',
      'Distance (km)',
      'Trips',
      'Gross Fares',
      'Cash',
      'Digital',
      'Tips',
      'Total Revenue',
      'Linked Expenses',
      'Shift Net',
      'Notes',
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
        TextCellValue('No shifts recorded in selected period'),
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
                  : 'Open',
            ),
            DoubleCellValue(_round2(durationHours)),
            TextCellValue(shift.isOpen ? 'Open' : 'Closed'),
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
        TextCellValue('TOTAL'),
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

  static void _buildFuelLogSheet(Sheet sheet, ExportReportData data) {
    final code = data.profile.currencyCode;
    final unit = data.profile.fuelUnit.sqlValue;
    var row = 0;

    final headers = <String>[
      'Date & Time',
      'Odometer (km)',
      'Distance Since Prev (km)',
      'Quantity ($unit)',
      'Unit Price',
      'Total Cost',
      'Full Tank',
      'Efficiency (km/$unit)',
      'Paid By',
      'Station / Vendor',
      'Notes',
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
        TextCellValue('No fuel logs recorded in selected period'),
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
            TextCellValue(expense.isFullTank ? 'Yes' : 'No'),
            item.kmPerFuelUnit != null
                ? DoubleCellValue(_round2(item.kmPerFuelUnit!))
                : null,
            TextCellValue(expense.paidBy.label),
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
        TextCellValue('TOTAL / AVG'),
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

  static void _buildAllExpensesSheet(Sheet sheet, ExportReportData data) {
    final code = data.profile.currencyCode;
    var row = 0;

    const headers = <String>[
      'Date & Time',
      'Category',
      'Amount',
      'Paid By',
      'Odometer (km)',
      'Linked Shift Date',
      'Vendor / Station',
      'Notes',
    ];

    _writeStyledRow(
      sheet,
      row++,
      headers.map(TextCellValue.new).toList(),
      defaultStyle: _headerStyle,
    );

    if (data.expenses.isEmpty) {
      _writeStyledRow(sheet, row++, <CellValue?>[
        TextCellValue('No expenses recorded in selected period'),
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
            TextCellValue(expense.category.label),
            _moneyCell(expense.amountMinor, code),
            TextCellValue(expense.paidBy.label),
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
        TextCellValue('TOTAL'),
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
