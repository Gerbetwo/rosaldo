import 'package:flutter_test/flutter_test.dart';

import 'package:rodasaldo/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter', () {
    test('formats whole integer COP amounts without decimal drift', () {
      expect(CurrencyFormatter.formatWhole(150000), r'$150.000');
      expect(CurrencyFormatter.formatWhole(0), r'$0');
      expect(CurrencyFormatter.formatWhole(-45000), r'-$45.000');
    });

    test('formats minor units accurately at presentation time', () {
      expect(CurrencyFormatter.formatMinorUnits(12345), r'$123.45');
      expect(CurrencyFormatter.formatMinorUnits(0), r'$0.00');
    });

    test('parses formatted integer strings cleanly', () {
      expect(CurrencyFormatter.tryParseWhole(r'$ 125.000'), 125000);
      expect(CurrencyFormatter.tryParseWhole(''), isNull);
      expect(CurrencyFormatter.tryParseWhole('-'), isNull);
    });

    test('formats and parses COP vs USD currency amounts cleanly', () {
      expect(
        CurrencyFormatter.formatAmount(50000, currencyCode: 'COP'),
        r'$50.000',
      );
      expect(
        CurrencyFormatter.formatAmount(1250, currencyCode: 'USD'),
        r'$12.50',
      );
      expect(
        CurrencyFormatter.tryParseInput('50.000', currencyCode: 'COP'),
        50000,
      );
      expect(
        CurrencyFormatter.tryParseInput('12.50', currencyCode: 'USD'),
        1250,
      );
      expect(
        CurrencyFormatter.formatPresentationRate(933.33, currencyCode: 'COP'),
        r'$933',
      );
    });
  });
}
