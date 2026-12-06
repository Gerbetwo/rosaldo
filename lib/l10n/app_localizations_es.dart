// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'RodaSaldo';

  @override
  String get navDashboard => 'Panel';

  @override
  String get navShifts => 'Turnos';

  @override
  String get navExpenses => 'Gastos';

  @override
  String get navExport => 'Exportar';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonDelete => 'Eliminar';

  @override
  String get commonSave => 'Guardar';

  @override
  String get commonClose => 'Cerrar';

  @override
  String get commonYes => 'Sí';

  @override
  String get commonNo => 'No';

  @override
  String get commonNotAvailable => 'N/D';

  @override
  String get commonToday => 'Hoy';

  @override
  String get commonYesterday => 'Ayer';

  @override
  String get commonAll => 'Todos';

  @override
  String get commonRequired => 'Requerido';

  @override
  String get commonInvalidInput => 'Entrada inválida';

  @override
  String get fuelUnitGallons => 'Galones';

  @override
  String get fuelUnitLiters => 'Litros';

  @override
  String get splitModeNet => '% Neto';

  @override
  String get splitModeGross => '% Bruto';

  @override
  String get splitModeQuota => 'Tarifa';

  @override
  String splitRuleNetPercent(String percent) {
    return '$percent% Neto';
  }

  @override
  String splitRuleGrossPercent(String percent) {
    return '$percent% Bruto';
  }

  @override
  String splitRuleQuotaShift(String amount) {
    return 'Tarifa $amount/turno';
  }

  @override
  String splitRuleNetOfProfit(String percent) {
    return '$percent de Utilidad Neta';
  }

  @override
  String splitRuleGrossOfRevenue(String percent) {
    return '$percent de Ingreso Bruto';
  }

  @override
  String splitRuleFixedDailyQuota(String amount) {
    return 'Tarifa Fija Diaria ($amount/turno)';
  }

  @override
  String get periodToday => 'Hoy';

  @override
  String get periodWeek => 'Semana';

  @override
  String get periodMonth => 'Mes';

  @override
  String get periodAll => 'Todo';

  @override
  String get categoryFuel => 'Combustible';

  @override
  String get categoryCommission => 'Comisión';

  @override
  String get categoryMaintenance => 'Mantenimiento';

  @override
  String get categoryCarWash => 'Lavado';

  @override
  String get categoryTolls => 'Peajes';

  @override
  String get categoryParking => 'Parqueadero';

  @override
  String get categoryFines => 'Multas';

  @override
  String get categoryInsurance => 'Seguro';

  @override
  String get categoryOther => 'Otro';

  @override
  String get paidByCarCash => 'Caja del carro';

  @override
  String get paidByDriver => 'Conductor';

  @override
  String get paidByOwner => 'Propietario';

  @override
  String dashboardLoadError(String error) {
    return 'Error al cargar el panel: $error';
  }

  @override
  String get dashboardQuickFuel => '+ Tanqueo';

  @override
  String get dashboardQuickExpense => '+ Gasto';

  @override
  String dashboardEmptyPeriod(String periodLabel) {
    return 'Aún no hay turnos ni gastos registrados para $periodLabel. Inicia un turno o registra combustible arriba.';
  }

  @override
  String dashboardShiftActive(String platform) {
    return 'Turno activo · $platform';
  }

  @override
  String dashboardShiftStartedDetails(
    String time,
    String duration,
    int odometer,
  ) {
    return 'Inicio $time · $duration · $odometer km';
  }

  @override
  String get dashboardEndShift => 'Cerrar turno';

  @override
  String get dashboardReadyToDrive => 'Listo para conducir';

  @override
  String dashboardOdometerReading(int odometer) {
    return 'Odómetro: $odometer km';
  }

  @override
  String get dashboardLogPastShift => 'Registrar turno pasado';

  @override
  String get dashboardStartShift => 'Iniciar turno';

  @override
  String get dashboardNetProfit => 'Utilidad Neta';

  @override
  String dashboardMarginBadge(String margin) {
    return '$margin% margen';
  }

  @override
  String get dashboardGrossRevenue => 'Ingresos Brutos';

  @override
  String get dashboardTotalExpenses => 'Gastos Totales';

  @override
  String get dashboardSettlementBreakdown => 'Liquidación';

  @override
  String get dashboardDistance => 'Distancia';

  @override
  String get dashboardNetPerKm => 'Neto / km';

  @override
  String get dashboardFuelCost => 'Combustible';

  @override
  String dashboardAvgKmPerUnit(String unit) {
    return 'Prom. km / $unit';
  }

  @override
  String get shiftsTitle => 'Turnos';

  @override
  String shiftsLoadError(String error) {
    return 'Error al cargar turnos: $error';
  }

  @override
  String get shiftsDeleteDialogTitle => '¿Eliminar turno?';

  @override
  String shiftsDeleteDialogBody(String platform, String date) {
    return '¿Eliminar el turno de $platform del $date? Los gastos asociados quedarán sin vínculo.';
  }

  @override
  String get shiftsDeletedSnackbar => 'Turno eliminado.';

  @override
  String get shiftsLogPastTooltip => 'Registrar turno pasado';

  @override
  String get shiftsStartShort => '+ Iniciar';

  @override
  String get shiftsEmptyTitle => 'Aún no hay turnos registrados';

  @override
  String get shiftsEmptyBody =>
      'Inicia tu turno al salir a trabajar o registra un turno completado en segundos.';

  @override
  String get shiftsLogCompletedButton => 'Registrar turno completado';

  @override
  String shiftsCardStartedOpen(String time) {
    return 'Inicio $time · Abierto';
  }

  @override
  String get shiftsCardOpenBadge => 'ABIERTO';

  @override
  String shiftsCardTripsCount(int count) {
    return '$count viajes';
  }

  @override
  String shiftsCardStartOdo(int odometer) {
    return 'Odo inicial: $odometer km';
  }

  @override
  String get shiftsCardActiveStatus => 'Activo';

  @override
  String get shiftsDeleteTooltip => 'Eliminar turno';

  @override
  String get shiftStartedSnackbar => 'Turno iniciado.';

  @override
  String get shiftClosedSnackbar => 'Turno cerrado y guardado.';

  @override
  String get shiftCompletedLoggedSnackbar => 'Turno completado guardado.';

  @override
  String get shiftUpdatedSnackbar => 'Turno actualizado.';

  @override
  String shiftSaveErrorSnackbar(String error) {
    return 'No se pudo guardar el turno: $error';
  }

  @override
  String get shiftSheetTitleStart => 'Iniciar turno';

  @override
  String get shiftSheetTitleEnd => 'Cerrar turno';

  @override
  String get shiftSheetTitleLogCompleted => 'Registrar turno completado';

  @override
  String get shiftSheetTitleEdit => 'Editar turno';

  @override
  String shiftStartedAtOdoBanner(String time, int odometer) {
    return 'Inició a las $time · Odo inicial: $odometer km';
  }

  @override
  String get shiftStartOdometerLabel => 'Odómetro inicial (km)';

  @override
  String get shiftStartOdometerError => 'Ingresa un odómetro inicial válido';

  @override
  String shiftPickStartLabel(String dateTime) {
    return 'Inicio $dateTime';
  }

  @override
  String shiftPickEndLabel(String dateTime) {
    return 'Fin $dateTime';
  }

  @override
  String get shiftEndOdometerLabel => 'Odómetro final (km)';

  @override
  String get shiftEndOdometerRequiredError => 'Ingresa el odómetro final';

  @override
  String shiftEndOdometerRangeError(int startOdometer) {
    return 'Debe ser >= odómetro inicial ($startOdometer km)';
  }

  @override
  String get shiftGrossEarningsLabel => 'Ingresos brutos';

  @override
  String get shiftGrossEarningsRequiredError =>
      'Ingresa los ingresos brutos (0 si no hubo)';

  @override
  String get shiftInvalidAmountError => 'Ingresa un monto válido';

  @override
  String get shiftSplitCashDigitalTips =>
      'Detallar efectivo / transferencias y propinas';

  @override
  String get shiftCashLabel => 'Efectivo';

  @override
  String get shiftDigitalLabel => 'Transferencias';

  @override
  String get shiftTipsLabel => 'Propinas';

  @override
  String get shiftTripsOptionalLabel => 'Viajes (opcional)';

  @override
  String get shiftNotesOptionalLabel => 'Notas (opcional)';

  @override
  String get shiftPlatformLabel => 'Plataforma';

  @override
  String get shiftLogCompletedInstead => 'Registrar turno ya terminado';

  @override
  String get shiftSubmitClose => 'Cerrar turno';

  @override
  String get shiftSubmitSaveCompleted => 'Guardar turno';

  @override
  String get shiftSubmitUpdate => 'Actualizar turno';

  @override
  String get expensesTitle => 'Gastos y Combustible';

  @override
  String expensesLoadError(String error) {
    return 'Error al cargar gastos: $error';
  }

  @override
  String get expensesDeleteDialogTitle => '¿Eliminar gasto?';

  @override
  String expensesDeleteDialogBody(String category, String date) {
    return '¿Eliminar este registro de $category del $date?';
  }

  @override
  String get expensesDeletedSnackbar => 'Gasto eliminado.';

  @override
  String get expensesPlusFuel => '+ Tanqueo';

  @override
  String get expensesPlusExpense => '+ Gasto';

  @override
  String get expensesEmptyAllTitle => 'Aún no hay gastos registrados';

  @override
  String expensesEmptyCategoryTitle(String category) {
    return 'No hay gastos de $category';
  }

  @override
  String get expensesEmptyBody =>
      'Registra tanqueos, comisiones, lavados y mantenimiento en segundos.';

  @override
  String get expensesFullTankTag => 'Tanque lleno';

  @override
  String get expensesDeleteTooltip => 'Eliminar gasto';

  @override
  String get quickExpenseUpdatedSnackbar => 'Gasto actualizado.';

  @override
  String get quickExpenseSavedSnackbar => 'Gasto guardado.';

  @override
  String quickExpenseSaveErrorSnackbar(String error) {
    return 'No se pudo guardar el gasto: $error';
  }

  @override
  String get quickExpenseTitleEdit => 'Editar gasto';

  @override
  String get quickExpenseTitleNew => 'Gasto rápido';

  @override
  String get quickExpenseAmountLabel => 'Monto';

  @override
  String get quickExpenseAmountError => 'Ingresa un monto mayor a 0';

  @override
  String get quickExpensePaidByLabel => 'Pagado por';

  @override
  String get quickExpenseOdometerLabel => 'Odómetro (km)';

  @override
  String get quickExpenseNotesVendorLabel => 'Nota / Proveedor (opcional)';

  @override
  String get quickExpenseSubmitUpdate => 'Actualizar gasto';

  @override
  String get quickExpenseSubmitSave => 'Guardar gasto';

  @override
  String get quickFuelUpdatedSnackbar => 'Tanqueo actualizado.';

  @override
  String get quickFuelSavedSnackbar => 'Tanqueo guardado.';

  @override
  String quickFuelSaveErrorSnackbar(String error) {
    return 'No se pudo guardar el tanqueo: $error';
  }

  @override
  String get quickFuelTitleEdit => 'Editar tanqueo';

  @override
  String get quickFuelTitleNew => 'Tanqueo rápido';

  @override
  String get quickFuelTotalCostLabel => 'Costo total';

  @override
  String get quickFuelAutoCalcFromQtyPrice =>
      'Calculado automáticamente según cantidad y precio';

  @override
  String get quickFuelTotalCostError =>
      'Ingresa un costo de combustible mayor a 0';

  @override
  String quickFuelQuantityLabel(String unit) {
    return 'Cantidad ($unit)';
  }

  @override
  String get quickFuelAutoCalculated => 'Calculado automáticamente';

  @override
  String quickFuelUnitPriceLabel(String unit) {
    return 'Precio / $unit';
  }

  @override
  String get quickFuelInvalidKmError => 'Ingresa un kilometraje válido';

  @override
  String get quickFuelFullTankSubtitle =>
      'Mejora la precisión del rendimiento de tanque a tanque';

  @override
  String get quickFuelStationLabel => 'Estación de servicio (opcional)';

  @override
  String get quickFuelAddStation => 'Agregar estación';

  @override
  String get quickFuelSubmitUpdate => 'Actualizar tanqueo';

  @override
  String get quickFuelSubmitSave => 'Guardar tanqueo';

  @override
  String get exportPresetThisWeek => 'Esta semana';

  @override
  String get exportPresetLastWeek => 'Semana pasada';

  @override
  String get exportPresetThisMonth => 'Este mes';

  @override
  String get exportPresetLastMonth => 'Mes pasado';

  @override
  String get exportPresetToday => 'Hoy';

  @override
  String get exportPresetAllTime => 'Todo el historial';

  @override
  String get exportPresetCustom => 'Personalizado';

  @override
  String get exportTitle => 'Exportar y Compartir';

  @override
  String exportLoadError(String error) {
    return 'Error al preparar la exportación: $error';
  }

  @override
  String exportFailedSnackbar(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get exportRecapCopiedSnackbar => 'Resumen copiado al portapapeles.';

  @override
  String get exportDeleteDialogTitle => '¿Eliminar archivo exportado?';

  @override
  String exportDeleteDialogBody(String fileName) {
    return '¿Eliminar \"$fileName\" del almacenamiento local?';
  }

  @override
  String exportDeletedSnackbar(String fileName) {
    return 'Se eliminó $fileName.';
  }

  @override
  String get exportGeneratingButton => 'Generando archivo Excel...';

  @override
  String get exportExcelShareButton => 'Exportar y Compartir Excel (.xlsx)';

  @override
  String get exportShareTextButton => 'Compartir resumen';

  @override
  String get exportCopyRecapButton => 'Copiar resumen';

  @override
  String get exportRecentTitle => 'Exportaciones recientes';

  @override
  String exportRecentLoadError(String error) {
    return 'No se pudieron leer las exportaciones: $error';
  }

  @override
  String get exportRecentEmpty => 'Aún no hay archivos .xlsx guardados.';

  @override
  String exportPreviewCounts(int shifts, int fuelLogs, int expenses) {
    return '$shifts Turnos · $fuelLogs Tanqueos · $expenses Gastos';
  }

  @override
  String exportEmptyPeriod(String range) {
    return 'No se encontraron turnos ni gastos para $range. Elige otro rango o registra movimientos primero.';
  }

  @override
  String exportPartyShareLabel(String name) {
    return 'Parte de $name';
  }

  @override
  String get exportShareReportTooltip => 'Compartir reporte';

  @override
  String get exportDeleteReportTooltip => 'Eliminar reporte';

  @override
  String exportFeedbackShared(String fileName) {
    return 'Compartido: $fileName';
  }

  @override
  String exportFeedbackSaved(String fileName) {
    return 'Guardado: $fileName';
  }

  @override
  String exportFeedbackSavedAt(String path) {
    return 'Reporte Excel guardado en $path';
  }

  @override
  String exportFeedbackShareClosed(String fileName) {
    return 'Compartir cerrado ($fileName)';
  }

  @override
  String exportFeedbackReportSavedAt(String path) {
    return 'Reporte guardado en $path';
  }

  @override
  String get exportFeedbackTextShared => 'Resumen compartido.';

  @override
  String get exportFeedbackShareCancelled => 'Envío cancelado.';

  @override
  String get exportFeedbackShareUnavailableCopied =>
      'Compartir no disponible; resumen copiado al portapapeles.';

  @override
  String recapHeader(String vehicle) {
    return 'Liquidación RodaSaldo — $vehicle';
  }

  @override
  String recapPeriod(String period) {
    return 'Período: $period';
  }

  @override
  String recapShiftsSummary(int total, int closed, int distance) {
    return 'Turnos: $total ($closed cerrados) · Distancia: $distance km';
  }

  @override
  String recapMarginSuffix(String margin) {
    return ' ($margin% margen)';
  }

  @override
  String get recapFuelCost => 'Costo Combustible';

  @override
  String get recapOtherExpenses => 'Otros Gastos';

  @override
  String recapSplitRule(String rule) {
    return 'Regla de reparto: $rule';
  }

  @override
  String recapOwnerLine(String owner, String amount) {
    return 'Propietario ($owner): $amount';
  }

  @override
  String recapDriverLine(String driver, String amount) {
    return 'Conductor ($driver): $amount';
  }

  @override
  String recapPaidByLine(String breakdown) {
    return 'Pagado por: $breakdown';
  }

  @override
  String recapSubject(String vehicle, String period) {
    return 'Reporte RodaSaldo: $vehicle ($period)';
  }

  @override
  String recapShareFileSubject(String fileName) {
    return 'Reporte RodaSaldo: $fileName';
  }

  @override
  String recapShareFileText(String fileName) {
    return 'Reporte Excel RodaSaldo ($fileName)';
  }

  @override
  String get excelSheetSummary => 'Resumen';

  @override
  String get excelSheetShifts => 'Turnos';

  @override
  String get excelSheetFuelLog => 'Combustible';

  @override
  String get excelSheetAllExpenses => 'Todos los Gastos';

  @override
  String get excelBannerTitle =>
      'RodaSaldo — Reporte Financiero y de Operación';

  @override
  String get excelMetaVehicle => 'Vehículo';

  @override
  String get excelMetaPlate => 'Placa';

  @override
  String get excelMetaDriver => 'Conductor';

  @override
  String get excelMetaOwner => 'Propietario';

  @override
  String get excelMetaPeriod => 'Período del reporte';

  @override
  String get excelMetaGeneratedAt => 'Generado el';

  @override
  String get excelMetaCurrency => 'Moneda';

  @override
  String get excelMetaFuelUnit => 'Unidad combustible';

  @override
  String get excelMetaSplitRule => 'Regla de reparto';

  @override
  String get excelSecProfitability => 'Rentabilidad y Liquidación';

  @override
  String get excelColMetric => 'Métrica';

  @override
  String get excelColValue => 'Valor';

  @override
  String get excelRowGrossFares => 'Tarifas brutas';

  @override
  String get excelRowTips => 'Propinas';

  @override
  String get excelRowTotalGrossRevenue => 'Ingresos brutos totales';

  @override
  String get excelRowCashEarnings => 'Ingresos en efectivo';

  @override
  String get excelRowDigitalEarnings => 'Ingresos digitales';

  @override
  String get excelRowFuelCost => 'Costo combustible';

  @override
  String get excelRowNonFuelExpenses => 'Otros gastos';

  @override
  String get excelRowTotalExpenses => 'Gastos totales';

  @override
  String get excelRowNetProfit => 'Utilidad neta';

  @override
  String get excelRowProfitMargin => 'Margen de utilidad (%)';

  @override
  String excelRowOwnerShare(String owner) {
    return 'Parte Propietario ($owner)';
  }

  @override
  String excelRowDriverShare(String driver) {
    return 'Parte Conductor ($driver)';
  }

  @override
  String get excelSecOperationalKpis => 'Indicadores Operativos';

  @override
  String get excelColKpi => 'Indicador';

  @override
  String get excelRowClosedShifts => 'Turnos cerrados';

  @override
  String get excelRowOpenShifts => 'Turnos abiertos';

  @override
  String get excelRowTotalTrips => 'Total viajes';

  @override
  String get excelRowTotalDistanceKm => 'Distancia total (km)';

  @override
  String get excelRowTotalHoursWorked => 'Horas trabajadas';

  @override
  String get excelRowRevenuePerKm => 'Ingreso / km';

  @override
  String get excelRowCostPerKm => 'Costo / km';

  @override
  String get excelRowNetProfitPerKm => 'Utilidad neta / km';

  @override
  String get excelRowNetProfitPerHr => 'Utilidad neta / hr';

  @override
  String excelRowAvgFuelEfficiency(String unit) {
    return 'Rendimiento prom. (km/$unit)';
  }

  @override
  String get excelSecExpensesByCategory => 'Gastos por Categoría';

  @override
  String get excelColCategory => 'Categoría';

  @override
  String get excelColEntriesCount => 'Cantidad';

  @override
  String get excelColTotalAmount => 'Monto total';

  @override
  String get excelColPercentTotal => '% del Total Gastos';

  @override
  String get excelEmptyExpenses => 'No hay gastos en el período seleccionado';

  @override
  String get excelSecExpensesByPayer => 'Gastos por Pagador';

  @override
  String get excelColPaidBy => 'Pagado por';

  @override
  String get excelEmptyShifts => 'No hay turnos en el período seleccionado';

  @override
  String get excelEmptyFuel => 'No hay tanqueos en el período seleccionado';

  @override
  String get excelTotalRow => 'TOTAL';

  @override
  String get excelTotalAvgRow => 'TOTAL / PROM';

  @override
  String get excelColDate => 'Fecha';

  @override
  String get excelColStartTime => 'Hora inicio';

  @override
  String get excelColEndTime => 'Hora fin';

  @override
  String get excelColDurationHours => 'Duración (h)';

  @override
  String get excelColStatus => 'Estado';

  @override
  String get excelColPlatform => 'Plataforma';

  @override
  String get excelColStartOdometer => 'Odómetro inicial (km)';

  @override
  String get excelColEndOdometer => 'Odómetro final (km)';

  @override
  String get excelColDistanceKm => 'Distancia (km)';

  @override
  String get excelColTrips => 'Viajes';

  @override
  String get excelColGrossFares => 'Tarifas brutas';

  @override
  String get excelColCash => 'Efectivo';

  @override
  String get excelColDigital => 'Digital';

  @override
  String get excelColTips => 'Propinas';

  @override
  String get excelColTotalRevenue => 'Ingreso total';

  @override
  String get excelColLinkedExpenses => 'Gastos vinculados';

  @override
  String get excelColShiftNet => 'Neto del turno';

  @override
  String get excelColNotes => 'Notas';

  @override
  String get excelStatusOpen => 'Abierto';

  @override
  String get excelStatusClosed => 'Cerrado';

  @override
  String get excelColDateTime => 'Fecha y hora';

  @override
  String get excelColOdometerKm => 'Odómetro (km)';

  @override
  String get excelColDistanceSincePrev => 'Distancia desde ant. (km)';

  @override
  String excelColQuantity(String unit) {
    return 'Cantidad ($unit)';
  }

  @override
  String get excelColUnitPrice => 'Precio unitario';

  @override
  String get excelColTotalCost => 'Costo total';

  @override
  String get excelColFullTank => 'Tanque lleno';

  @override
  String excelColEfficiency(String unit) {
    return 'Rendimiento (km/$unit)';
  }

  @override
  String get excelColStationVendor => 'Estación / Proveedor';

  @override
  String get excelColAmount => 'Monto';

  @override
  String get excelColLinkedShiftDate => 'Fecha turno vinculado';

  @override
  String get excelColVendorStation => 'Proveedor / Estación';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsSavedSnackbar => 'Configuración del vehículo guardada.';

  @override
  String settingsSaveErrorSnackbar(String error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String settingsLoadError(String error) {
    return 'Error al cargar ajustes: $error';
  }

  @override
  String get settingsVehicleSection => 'Perfil del Vehículo';

  @override
  String get settingsVehicleNameLabel => 'Nombre del vehículo';

  @override
  String get settingsVehicleNameHint => 'Ej. Chevrolet Spark GT';

  @override
  String get settingsVehicleNameError =>
      'El nombre del vehículo es obligatorio';

  @override
  String get settingsPlateLabel => 'Placa (opcional)';

  @override
  String get settingsOdometerLabel => 'Odómetro actual';

  @override
  String get settingsOdometerError => 'Ingresa >= 0';

  @override
  String get settingsDriverNameLabel => 'Nombre del conductor';

  @override
  String get settingsOwnerNameLabel => 'Nombre del propietario';

  @override
  String get settingsCurrencyUnitsSection => 'Moneda y Unidades';

  @override
  String get settingsCurrencyCodeLabel => 'Código de moneda';

  @override
  String get settingsCurrencyCodeHint => 'COP, USD';

  @override
  String get settingsCurrencySymbolLabel => 'Símbolo';

  @override
  String get settingsFuelUnitLabel => 'Unidad de combustible';

  @override
  String get settingsSplitSection => 'Regla de Liquidación';

  @override
  String get settingsQuotaLabel => 'Tarifa diaria fija por turno';

  @override
  String get settingsQuotaError => 'Ingresa una tarifa >= 0';

  @override
  String get settingsOwnerShareLabel => 'Porcentaje del propietario (%)';

  @override
  String settingsDriverShareHelper(String percent) {
    return 'Parte del conductor: $percent%';
  }

  @override
  String get settingsPercentRangeError => 'Ingresa un porcentaje entre 0 y 100';

  @override
  String get settingsSaveButton => 'Guardar ajustes';

  @override
  String get settingsAppPreferencesSection => 'Apariencia e Idioma';

  @override
  String get settingsThemeLabel => 'Tema';

  @override
  String get settingsThemeSystem => 'Sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageLabel => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Sistema';

  @override
  String get settingsLanguageEnglish => 'Inglés';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsDataBackupSection => 'Datos y Respaldo';

  @override
  String get settingsLastBackupLabel => 'Último respaldo';

  @override
  String get settingsLastBackupNever => 'Nunca';

  @override
  String settingsLocalRecordsSummary(int shifts, int expenses) {
    return '$shifts turnos · $expenses gastos guardados localmente';
  }

  @override
  String get settingsCreateBackupButton => 'Crear respaldo (.json)';

  @override
  String get settingsRestoreBackupButton => 'Restaurar respaldo (.json)';

  @override
  String get settingsRestorePreviewTitle => '¿Restaurar respaldo?';

  @override
  String get settingsRestorePreviewWarning =>
      'Al restaurar se reemplazarán todos los registros actuales de vehículo, turnos y gastos. Esta acción no se puede deshacer.';

  @override
  String settingsRestorePreviewDate(String date) {
    return 'Fecha del respaldo: $date';
  }

  @override
  String settingsRestorePreviewVehicle(String vehicle) {
    return 'Vehículo: $vehicle';
  }

  @override
  String settingsRestorePreviewCounts(int shifts, int expenses) {
    return 'Registros: $shifts turnos · $expenses gastos';
  }

  @override
  String get settingsRestoreConfirmButton => 'Restaurar datos';

  @override
  String settingsBackupCreatedShared(String fileName) {
    return 'Respaldo compartido: $fileName';
  }

  @override
  String settingsBackupCreatedSaved(String fileName) {
    return 'Respaldo guardado: $fileName';
  }

  @override
  String settingsBackupSavedAt(String path) {
    return 'Respaldo guardado en $path';
  }

  @override
  String settingsBackupFailed(String error) {
    return 'Error al crear respaldo: $error';
  }

  @override
  String settingsRestoreSuccess(int shifts, int expenses) {
    return 'Se restauraron $shifts turnos y $expenses gastos.';
  }

  @override
  String settingsRestoreFailed(String error) {
    return 'Error al restaurar: $error';
  }

  @override
  String get backupErrorInvalidJson =>
      'El archivo seleccionado no es un JSON válido.';

  @override
  String get backupErrorUnsupportedVersion =>
      'Versión de respaldo no compatible.';

  @override
  String get backupErrorWrongAppId => 'Este archivo no pertenece a RodaSaldo.';

  @override
  String get backupErrorCorruptData =>
      'El respaldo tiene datos faltantes o inválidos.';

  @override
  String get backupErrorBrokenLinks =>
      'El respaldo contiene registros con vínculos rotos.';

  @override
  String settingsAppVersion(String version, String buildNumber) {
    return 'RodaSaldo v$version (Compilación $buildNumber)';
  }
}
