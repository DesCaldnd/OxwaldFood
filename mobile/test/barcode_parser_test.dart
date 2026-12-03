import 'package:flutter_test/flutter_test.dart';

import 'package:oxwaldfood/core/parsers/barcode_parser.dart';

void main() {
  group('BarcodeParser', () {
    test('parses GS1 DataMatrix with AIM prefix, AI 01, 21, 17, 3103', () {
      const raw = ']d20104607025392408215ABC123\x1d172612253103000450\x1d93dGVz';
      final res = BarcodeParser.parse(raw);

      expect(res.type, ParsedBarcodeType.chestnyZnak);
      expect(res.isChestnyZnak, isTrue);
      expect(res.gtin, '04607025392408');
      expect(res.ean13, '4607025392408');
      expect(res.serialCode, '5ABC123');
      expect(res.weightGrams, 450);
      expect(res.expiresAt, isNotNull);
      expect(res.expiresAt!.year, 2026);
      expect(res.expiresAt!.month, 12);
      expect(res.expiresAt!.day, 25);
    });

    test('parses GS1 DataMatrix with AI 7003 datetime expiry', () {
      const raw = '0104600494695018215XYZ99\x1d70032612181430\x1d93abcd';
      final res = BarcodeParser.parse(raw);

      expect(res.isChestnyZnak, isTrue);
      expect(res.gtin, '04600494695018');
      expect(res.serialCode, '5XYZ99');
      expect(res.expiresAt, DateTime(2026, 12, 18, 14, 30));
    });

    test('parses parenthesized GS1 DataMatrix string', () {
      const raw = '(01)04607025392408(21)SER9876(17)270115(3103)000900';
      final res = BarcodeParser.parse(raw);

      expect(res.isChestnyZnak, isTrue);
      expect(res.ean13, '4607025392408');
      expect(res.serialCode, 'SER9876');
      expect(res.weightGrams, 900);
      expect(res.expiresAt?.year, 2027);
      expect(res.expiresAt?.month, 1);
      expect(res.expiresAt?.day, 15);
    });

    test('parses weighted store barcode 20-29 with PLU and grams', () {
      const raw = '2200451008504';
      final res = BarcodeParser.parse(raw);

      expect(res.type, ParsedBarcodeType.weightedStore);
      expect(res.isWeightedStore, isTrue);
      expect(res.weightedPluPrefix, '2200451');
      expect(res.weightGrams, 850);
    });

    test('parses standard EAN-13 and EAN-8 barcodes', () {
      final ean13 = BarcodeParser.parse('4607025392408');
      expect(ean13.type, ParsedBarcodeType.ean);
      expect(ean13.ean13, '4607025392408');
      expect(ean13.gtin, '04607025392408');

      final ean8 = BarcodeParser.parse('46012345');
      expect(ean8.type, ParsedBarcodeType.ean);
      expect(ean8.ean13, '46012345');
    });

    test('returns unknown for invalid or empty barcodes', () {
      expect(BarcodeParser.parse('').type, ParsedBarcodeType.unknown);
      expect(BarcodeParser.parse('not-a-barcode').type, ParsedBarcodeType.unknown);
    });
  });
}
