import 'package:flutter_test/flutter_test.dart';

import 'package:oxwaldfood/core/parsers/date_ocr_parser.dart';

void main() {
  final refNow = DateTime(2026, 12, 3, 12, 0);

  group('DateOcrParser', () {
    test('parses DD.MM.YYYY and DD.MM.YY formats', () {
      final r1 = DateOcrParser.parse('Годен до: 25.12.2026', now: refNow);
      expect(r1, isNotNull);
      expect(r1!.expiryDate.year, 2026);
      expect(r1.expiryDate.month, 12);
      expect(r1.expiryDate.day, 25);

      final r2 = DateOcrParser.parse('До 08.01.27 партия 44', now: refNow);
      expect(r2, isNotNull);
      expect(r2!.expiryDate.year, 2027);
      expect(r2.expiryDate.month, 1);
      expect(r2.expiryDate.day, 8);
    });

    test('parses slash and ISO YYYY-MM-DD formats', () {
      final r1 = DateOcrParser.parse('EXP 19/02/2027', now: refNow);
      expect(r1, isNotNull);
      expect(r1!.expiryDate.year, 2027);
      expect(r1.expiryDate.month, 2);
      expect(r1.expiryDate.day, 19);

      final r2 = DateOcrParser.parse('BEST BEFORE 2027-03-10', now: refNow);
      expect(r2, isNotNull);
      expect(r2!.expiryDate.year, 2027);
      expect(r2.expiryDate.month, 3);
      expect(r2.expiryDate.day, 10);
    });

    test('parses Russian month abbreviations and full names', () {
      final r1 = DateOcrParser.parse('Употребить до 18 дек 2026', now: refNow);
      expect(r1, isNotNull);
      expect(r1!.expiryDate.year, 2026);
      expect(r1.expiryDate.month, 12);
      expect(r1.expiryDate.day, 18);

      final r2 = DateOcrParser.parse('Годен до 05 янв 27', now: refNow);
      expect(r2, isNotNull);
      expect(r2!.expiryDate.year, 2027);
      expect(r2.expiryDate.month, 1);
      expect(r2.expiryDate.day, 5);
    });

    test('selects later date when production and expiry dates are printed together', () {
      final r = DateOcrParser.parse(
        'Дата изг. 01.12.2026\nГоден до 15.12.2026',
        now: refNow,
      );
      expect(r, isNotNull);
      expect(r!.productionDate?.day, 1);
      expect(r.expiryDate.day, 15);
      expect(r.expiryDate.month, 12);
      expect(r.allDetectedDates.length, 2);
    });

    test('computes expiry from production date + Russian duration hint', () {
      final r = DateOcrParser.parse(
        'Изготовлено 01.12.2026. Срок годности 14 суток при +4С',
        now: refNow,
      );
      expect(r, isNotNull);
      expect(r!.productionDate?.day, 1);
      expect(r.expiryDate.year, 2026);
      expect(r.expiryDate.month, 12);
      expect(r.expiryDate.day, 15);
    });

    test('handles OCR lookalike O/0 in numeric date and ignores malformed text', () {
      final r1 = DateOcrParser.parse('Годен до 15.12.2O26', now: refNow);
      expect(r1, isNotNull);
      expect(r1!.expiryDate.year, 2026);
      expect(r1.expiryDate.month, 12);
      expect(r1.expiryDate.day, 15);

      expect(DateOcrParser.parse('99.99.2026 без даты', now: refNow), isNull);
      expect(DateOcrParser.parse('   ', now: refNow), isNull);
    });
  });
}
