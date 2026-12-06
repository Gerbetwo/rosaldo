import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/features/expenses/domain/fuel_math.dart';

void main() {
  group('FuelMath', () {
    test(
      'computes missing field among total cost, quantity, and unit price',
      () {
        expect(
          FuelMath.computeTotalCostMinor(
            quantityMilliUnits: 5250,
            unitPriceMinor: 16000,
          ),
          84000,
        );
        expect(
          FuelMath.computeQuantityMilliUnits(
            totalCostMinor: 50000,
            unitPriceMinor: 15500,
          ),
          3226,
        );
        expect(
          FuelMath.computeUnitPriceMinor(
            totalCostMinor: 84000,
            quantityMilliUnits: 5250,
          ),
          16000,
        );
      },
    );

    test('parses and formats milli-units without float drift', () {
      expect(FuelMath.tryParseMilliUnits('5.25'), 5250);
      expect(FuelMath.tryParseMilliUnits('5,250'), 5250);
      expect(FuelMath.tryParseMilliUnits('0'), isNull);
      expect(FuelMath.formatMilliUnits(5250), '5.25');
      expect(FuelMath.formatMilliUnits(5000), '5');
    });
  });
}
