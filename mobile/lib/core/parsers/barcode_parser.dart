enum ParsedBarcodeType {
  ean,
  chestnyZnak,
  weightedStore,
  unknown,
}

class ParsedBarcode {
  final ParsedBarcodeType type;
  final String rawCode;
  final String? gtin;
  final String? ean13;
  final String? serialCode;
  final DateTime? expiresAt;
  final DateTime? productionDate;
  final int? weightGrams;
  final String? weightedPluPrefix;

  const ParsedBarcode({
    required this.type,
    required this.rawCode,
    this.gtin,
    this.ean13,
    this.serialCode,
    this.expiresAt,
    this.productionDate,
    this.weightGrams,
    this.weightedPluPrefix,
  });

  bool get isChestnyZnak => type == ParsedBarcodeType.chestnyZnak;
  bool get isWeightedStore => type == ParsedBarcodeType.weightedStore;
  bool get isEan => type == ParsedBarcodeType.ean;
}

class BarcodeParser {
  BarcodeParser._();

  static const String _gs = '\x1d';

  /// Parses GS1 DataMatrix (Chestny Znak), weighted store barcodes (20–29), or EAN/UPC locally.
  static ParsedBarcode parse(String rawInput) {
    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      return ParsedBarcode(type: ParsedBarcodeType.unknown, rawCode: rawInput);
    }

    // 1. Check GS1 DataMatrix / Chestny Znak
    final gs1 = _tryParseGs1(trimmed);
    if (gs1 != null) return gs1;

    // 2. Numeric-only barcode checks
    final digitsOnly = trimmed.replaceAll(RegExp(r'\s+'), '');
    if (RegExp(r'^\d+$').hasMatch(digitsOnly)) {
      // Weighted store barcode: 13 digits starting with 20..29
      if (digitsOnly.length == 13) {
        final prefix2 = int.tryParse(digitsOnly.substring(0, 2)) ?? 0;
        if (prefix2 >= 20 && prefix2 <= 29) {
          final pluPrefix = digitsOnly.substring(0, 7);
          final weightGrams = int.tryParse(digitsOnly.substring(7, 12)) ?? 0;
          return ParsedBarcode(
            type: ParsedBarcodeType.weightedStore,
            rawCode: trimmed,
            ean13: digitsOnly,
            gtin: '0$digitsOnly',
            weightGrams: weightGrams,
            weightedPluPrefix: pluPrefix,
          );
        }

        // Standard EAN-13
        return ParsedBarcode(
          type: ParsedBarcodeType.ean,
          rawCode: trimmed,
          ean13: digitsOnly,
          gtin: '0$digitsOnly',
        );
      }

      // EAN-8, UPC-A (12), GTIN-14 (14)
      if (digitsOnly.length == 8 || digitsOnly.length == 12 || digitsOnly.length == 14) {
        final ean13 = digitsOnly.length == 14 && digitsOnly.startsWith('0')
            ? digitsOnly.substring(1)
            : digitsOnly.length == 12
                ? '0$digitsOnly'
                : digitsOnly;
        final gtin = digitsOnly.padLeft(14, '0');
        return ParsedBarcode(
          type: ParsedBarcodeType.ean,
          rawCode: trimmed,
          ean13: ean13,
          gtin: gtin,
        );
      }
    }

    return ParsedBarcode(type: ParsedBarcodeType.unknown, rawCode: trimmed);
  }

  static ParsedBarcode? _tryParseGs1(String input) {
    var code = input;

    // Strip AIM symbology prefixes like ]d2, ]C1, ]Q3
    if (code.length > 3 && code.startsWith(']')) {
      final aim = code.substring(0, 3);
      if (aim == ']d2' || aim == ']C1' || aim == ']Q3' || aim == ']e0') {
        code = code.substring(3);
      }
    }
    while (code.startsWith(_gs)) {
      code = code.substring(1);
    }

    // Support human-readable parenthesized GS1: "(01)04607025392408(21)5abcde(17)261225"
    if (code.contains('(01)')) {
      return _parseParenthesizedGs1(input, code);
    }

    // Raw GS1 starts with AI 01 + 14 digits + additional AIs (like 21...)
    if (code.length > 18 && code.startsWith('01')) {
      final candidateGtin = code.substring(2, 16);
      if (RegExp(r'^\d{14}$').hasMatch(candidateGtin)) {
        return _parseRawGs1(input, code);
      }
    }

    return null;
  }

  static ParsedBarcode? _parseParenthesizedGs1(String rawInput, String code) {
    final regex = RegExp(r'\((\d{2,4})\)([^\(]*)');
    final matches = regex.allMatches(code).toList();
    if (matches.isEmpty) return null;

    String? gtin;
    String? serial;
    DateTime? expiresAt;
    DateTime? prodDate;
    int? weightGrams;

    for (final m in matches) {
      final ai = m.group(1)!;
      final val = m.group(2)!.replaceAll(_gs, '');
      switch (ai) {
        case '01':
          if (val.length == 14 && RegExp(r'^\d{14}$').hasMatch(val)) {
            gtin = val;
          }
          break;
        case '21':
          serial = val;
          break;
        case '17':
          expiresAt = _parseYyMmDd(val);
          break;
        case '11':
          prodDate = _parseYyMmDd(val);
          break;
        case '7003':
          expiresAt = _parseYyMmDdHhMm(val) ?? expiresAt;
          break;
        case '3103':
          weightGrams = int.tryParse(val);
          break;
      }
    }

    if (gtin == null) return null;
    final ean13 = gtin.startsWith('0') ? gtin.substring(1) : gtin;
    return ParsedBarcode(
      type: ParsedBarcodeType.chestnyZnak,
      rawCode: rawInput,
      gtin: gtin,
      ean13: ean13,
      serialCode: serial,
      expiresAt: expiresAt,
      productionDate: prodDate,
      weightGrams: weightGrams,
    );
  }

  static ParsedBarcode? _parseRawGs1(String rawInput, String code) {
    String? gtin;
    String? serial;
    DateTime? expiresAt;
    DateTime? prodDate;
    int? weightGrams;

    int i = 0;
    int safety = 0;
    while (i < code.length && safety < 40) {
      safety++;
      if (code[i] == _gs) {
        i++;
        continue;
      }

      if (_matchesAt(code, i, '01') && i + 16 <= code.length) {
        gtin = code.substring(i + 2, i + 16);
        i += 16;
      } else if (_matchesAt(code, i, '17') && i + 8 <= code.length) {
        final parsed = _parseYyMmDd(code.substring(i + 2, i + 8));
        if (parsed != null) expiresAt = parsed;
        i += 8;
      } else if (_matchesAt(code, i, '11') && i + 8 <= code.length) {
        final parsed = _parseYyMmDd(code.substring(i + 2, i + 8));
        if (parsed != null) prodDate = parsed;
        i += 8;
      } else if (_matchesAt(code, i, '7003') && i + 14 <= code.length) {
        final parsed = _parseYyMmDdHhMm(code.substring(i + 4, i + 14));
        if (parsed != null) expiresAt = parsed;
        i += 14;
      } else if (_matchesAt(code, i, '3103') && i + 10 <= code.length) {
        weightGrams = int.tryParse(code.substring(i + 4, i + 10));
        i += 10;
      } else if (_matchesAt(code, i, '21')) {
        i += 2;
        final gsPos = code.indexOf(_gs, i);
        if (gsPos != -1) {
          serial = code.substring(i, gsPos);
          i = gsPos + 1;
        } else {
          // No GS separator: consume until known trailing AI (93, 91, 92, 17, 7003, 3103) or end.
          final nextAi = _findNextAiWithoutGs(code, i);
          serial = code.substring(i, nextAi);
          i = nextAi;
        }
      } else if (_matchesAt(code, i, '91') ||
          _matchesAt(code, i, '92') ||
          _matchesAt(code, i, '93') ||
          _matchesAt(code, i, '10')) {
        // Variable-length AI (crypto tail / batch): advance to next GS or end
        final gsPos = code.indexOf(_gs, i + 2);
        if (gsPos == -1) break;
        i = gsPos + 1;
      } else {
        // Unknown token: skip to next GS or exit
        final gsPos = code.indexOf(_gs, i);
        if (gsPos == -1) break;
        i = gsPos + 1;
      }
    }

    if (gtin == null) return null;
    final ean13 = gtin.startsWith('0') ? gtin.substring(1) : gtin;
    return ParsedBarcode(
      type: ParsedBarcodeType.chestnyZnak,
      rawCode: rawInput,
      gtin: gtin,
      ean13: ean13,
      serialCode: serial,
      expiresAt: expiresAt,
      productionDate: prodDate,
      weightGrams: weightGrams,
    );
  }

  static bool _matchesAt(String s, int index, String prefix) {
    if (index + prefix.length > s.length) return false;
    return s.substring(index, index + prefix.length) == prefix;
  }

  static int _findNextAiWithoutGs(String code, int start) {
    // Typical Chestny Znak serial is 6-13 chars; check for 93xxxx, 91xxxx, 7003xxxxxxxxxx, 3103xxxxxx, 17xxxxxx
    for (int pos = start + 5; pos < code.length; pos++) {
      if (_matchesAt(code, pos, '7003') &&
          pos + 14 <= code.length &&
          RegExp(r'^\d{10}$').hasMatch(code.substring(pos + 4, pos + 14))) {
        return pos;
      }
      if (_matchesAt(code, pos, '3103') &&
          pos + 10 <= code.length &&
          RegExp(r'^\d{6}$').hasMatch(code.substring(pos + 4, pos + 10))) {
        return pos;
      }
      if (_matchesAt(code, pos, '17') &&
          pos + 8 <= code.length &&
          _parseYyMmDd(code.substring(pos + 2, pos + 8)) != null &&
          (pos + 8 == code.length ||
              _matchesAt(code, pos + 8, '93') ||
              _matchesAt(code, pos + 8, '91') ||
              _matchesAt(code, pos + 8, '3103'))) {
        return pos;
      }
      if (_matchesAt(code, pos, '93') && pos + 6 == code.length) {
        return pos;
      }
    }
    return code.length;
  }

  static DateTime? _parseYyMmDd(String s) {
    if (s.length != 6 || !RegExp(r'^\d{6}$').hasMatch(s)) return null;
    final yy = int.parse(s.substring(0, 2));
    final mm = int.parse(s.substring(2, 4));
    final dd = int.parse(s.substring(4, 6));
    if (mm < 1 || mm > 12) return null;
    final year = 2000 + yy;
    final lastDay = DateTime(year, mm + 1, 0).day;
    final day = dd == 0 ? lastDay : dd;
    if (day < 1 || day > lastDay) return null;
    return DateTime(year, mm, day, 23, 59);
  }

  static DateTime? _parseYyMmDdHhMm(String s) {
    if (s.length != 10 || !RegExp(r'^\d{10}$').hasMatch(s)) return null;
    final yy = int.parse(s.substring(0, 2));
    final mm = int.parse(s.substring(2, 4));
    final dd = int.parse(s.substring(4, 6));
    final hh = int.parse(s.substring(6, 8));
    final min = int.parse(s.substring(8, 10));
    if (mm < 1 || mm > 12 || hh > 23 || min > 59) return null;
    final year = 2000 + yy;
    final lastDay = DateTime(year, mm + 1, 0).day;
    if (dd < 1 || dd > lastDay) return null;
    return DateTime(year, mm, dd, hh, min);
  }
}
