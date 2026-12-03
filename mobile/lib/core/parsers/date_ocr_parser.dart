class DateOcrResult {
  final DateTime expiryDate;
  final DateTime? productionDate;
  final List<DateTime> allDetectedDates;
  final String explanation;

  const DateOcrResult({
    required this.expiryDate,
    this.productionDate,
    required this.allDetectedDates,
    required this.explanation,
  });
}

class DateOcrParser {
  DateOcrParser._();

  static const Map<String, int> _russianMonths = {
    'янв': 1,
    'января': 1,
    'январь': 1,
    'фев': 2,
    'февр': 2,
    'февраля': 2,
    'февраль': 2,
    'мар': 3,
    'марта': 3,
    'март': 3,
    'апр': 4,
    'апреля': 4,
    'апрель': 4,
    'май': 5,
    'мая': 5,
    'июн': 6,
    'июня': 6,
    'июнь': 6,
    'июл': 7,
    'июля': 7,
    'июль': 7,
    'авг': 8,
    'августа': 8,
    'август': 8,
    'сен': 9,
    'сент': 9,
    'сентября': 9,
    'сентябрь': 9,
    'окт': 10,
    'октября': 10,
    'октябрь': 10,
    'ноя': 11,
    'нояб': 11,
    'ноября': 11,
    'ноябрь': 11,
    'дек': 12,
    'декабря': 12,
    'декабрь': 12,
    // English/Latin fallback on imported packaging
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'sept': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };

  /// Parses Russian packaging OCR text and extracts the best expiry date.
  static DateOcrResult? parse(String rawText, {DateTime? now}) {
    if (rawText.trim().isEmpty) return null;
    final refNow = now ?? DateTime.now();
    final minYear = refNow.year - 3;
    final maxYear = refNow.year + 15;

    final normalized = _normalizeOcrText(rawText);
    final candidates = <DateTime>[];

    // 1. ISO YYYY-MM-DD or YYYY.MM.DD or YYYY/MM/DD
    final isoRegex = RegExp(r'(?<!\d)(20\d{2})[\.\-/](\d{1,2})[\.\-/](\d{1,2})(?!\d)');
    for (final m in isoRegex.allMatches(normalized)) {
      final y = int.tryParse(m.group(1)!);
      final mo = int.tryParse(m.group(2)!);
      final d = int.tryParse(m.group(3)!);
      final dt = _buildValidDate(y, mo, d, minYear, maxYear);
      if (dt != null) candidates.add(dt);
    }

    // 2. DD.MM.YYYY, DD.MM.YY, DD/MM/YYYY, DD/MM/YY, DD-MM-YYYY, DD-MM-YY
    final dmyRegex = RegExp(r'(?<!\d)(\d{1,2})[\.\-/](\d{1,2})[\.\-/](\d{2,4})(?!\d)');
    for (final m in dmyRegex.allMatches(normalized)) {
      final d = int.tryParse(m.group(1)!);
      final mo = int.tryParse(m.group(2)!);
      final rawY = int.tryParse(m.group(3)!);
      if (rawY == null) continue;
      // Skip matches that were actually ISO YYYY-MM-DD (first group > 31)
      if (d != null && d > 31) continue;
      final y = rawY < 100 ? 2000 + rawY : rawY;
      final dt = _buildValidDate(y, mo, d, minYear, maxYear);
      if (dt != null) candidates.add(dt);
    }

    // 3. Russian / Latin text months: "18 дек 2026", "05 янв 27", "12 января 2027"
    final monthNamesPattern = _russianMonths.keys.join('|');
    final textMonthRegex = RegExp(
      r'(?<!\d)(\d{1,2})[\s\.\-]+(' + monthNamesPattern + r')\.?[\s\.\-]+(\d{2,4})(?!\d)',
      caseSensitive: false,
      unicode: true,
    );
    for (final m in textMonthRegex.allMatches(normalized.toLowerCase())) {
      final d = int.tryParse(m.group(1)!);
      final mo = _russianMonths[m.group(2)!.toLowerCase()];
      final rawY = int.tryParse(m.group(3)!);
      if (rawY == null) continue;
      final y = rawY < 100 ? 2000 + rawY : rawY;
      final dt = _buildValidDate(y, mo, d, minYear, maxYear);
      if (dt != null) candidates.add(dt);
    }

    // Deduplicate and sort ascending
    final uniqueMap = <String, DateTime>{};
    for (final dt in candidates) {
      final key = '${dt.year}-${dt.month}-${dt.day}';
      uniqueMap[key] = dt;
    }
    final sorted = uniqueMap.values.toList()..sort();

    if (sorted.isEmpty) return null;

    // If 2+ dates found (e.g., manufactured + expiry), select the later valid date!
    if (sorted.length >= 2) {
      final expiry = sorted.last;
      final prod = sorted.first;
      return DateOcrResult(
        expiryDate: expiry,
        productionDate: prod,
        allDetectedDates: sorted,
        explanation:
            'Найдено ${sorted.length} даты (производство и срок годности) — выбрана более поздняя',
      );
    }

    // Single date found: check for duration hints like "срок годности 14 суток", "годен 30 дней", "хранить 6 месяцев"
    final single = sorted.first;
    final durationHint = _extractShelfLifeDuration(normalized.toLowerCase());
    if (durationHint != null) {
      // Only add duration if the single date looks like a production date
      // (either <= today+2d or accompanied by production markers or explicit shelf-life wording)
      final looksLikeProd = single.isBefore(refNow.add(const Duration(days: 2))) ||
          _hasProductionKeyword(normalized.toLowerCase()) ||
          _hasShelfLifeKeyword(normalized.toLowerCase());
      if (looksLikeProd) {
        final computedExpiry = _addCalendarDuration(single, durationHint);
        return DateOcrResult(
          expiryDate: computedExpiry,
          productionDate: single,
          allDetectedDates: sorted,
          explanation:
              'Дата производства + срок хранения (${durationHint.label}) → рассчитан срок годности',
        );
      }
    }

    return DateOcrResult(
      expiryDate: single,
      productionDate: null,
      allDetectedDates: sorted,
      explanation: 'Распознана дата на упаковке',
    );
  }

  static String _normalizeOcrText(String input) {
    // Fix common OCR lookalikes inside numeric date chunks like "15.12.2O26" -> "15.12.2026"
    var text = input.replaceAll(',', '.');
    text = text.replaceAllMapped(
      RegExp(r'(?<!\p{L})([0-9OoОоIl]{1,4}[\.\-/][0-9OoОоIl]{1,2}[\.\-/][0-9OoОоIl]{2,4})(?!\p{L})',
          unicode: true),
      (m) => m
          .group(1)!
          .replaceAll('O', '0')
          .replaceAll('o', '0')
          .replaceAll('О', '0')
          .replaceAll('о', '0')
          .replaceAll('I', '1')
          .replaceAll('l', '1'),
    );
    return text;
  }

  static DateTime? _buildValidDate(int? year, int? month, int? day, int minYear, int maxYear) {
    if (year == null || month == null || day == null) return null;
    if (year < minYear || year > maxYear) return null;
    if (month < 1 || month > 12) return null;
    if (day < 1 || day > 31) return null;
    final daysInMonth = DateTime(year, month + 1, 0).day;
    if (day > daysInMonth) return null;
    return DateTime(year, month, day, 23, 59);
  }

  static bool _hasProductionKeyword(String lower) {
    return RegExp(r'(изг|произв|выраб|дата\s*изг|упак|фасов)', unicode: true).hasMatch(lower);
  }

  static bool _hasShelfLifeKeyword(String lower) {
    return RegExp(r'(срок\s*годн|годен\s*\d|хранить\s*\d|срок\s*хран)', unicode: true).hasMatch(lower);
  }

  static _ShelfDuration? _extractShelfLifeDuration(String lower) {
    // Pattern: optional prefix ("срок годности", "годен", "хранить") + number + unit
    final match = RegExp(
      r'(?:срок\s*(?:годности|хранения)|годен|хранить)[^\d]{0,18}(\d{1,3})\s*(сут(?:ок|ки)?|дн(?:ей|я)?|день|мес(?:яц(?:ев|а)?)?|год(?:а)?|лет|час(?:ов|а)?|ч\b)',
      unicode: true,
    ).firstMatch(lower);
    if (match == null) return null;

    final value = int.tryParse(match.group(1)!);
    final unit = match.group(2)!;
    if (value == null || value <= 0) return null;

    if (unit.startsWith('сут') || unit.startsWith('дн') || unit == 'день') {
      return _ShelfDuration(days: value, label: '$value сут.');
    }
    if (unit.startsWith('мес')) {
      return _ShelfDuration(months: value, label: '$value мес.');
    }
    if (unit.startsWith('год') || unit == 'лет') {
      return _ShelfDuration(years: value, label: '$value г.');
    }
    if (unit.startsWith('час') || unit == 'ч') {
      return _ShelfDuration(hours: value, label: '$value ч.');
    }
    return null;
  }

  static DateTime _addCalendarDuration(DateTime base, _ShelfDuration d) {
    if (d.hours > 0) return base.add(Duration(hours: d.hours));
    if (d.days > 0) return base.add(Duration(days: d.days));
    final targetYear = base.year + d.years;
    final targetMonth = base.month + d.months;
    final maxDay = DateTime(targetYear, targetMonth + 1, 0).day;
    final clampedDay = base.day > maxDay ? maxDay : base.day;
    return DateTime(targetYear, targetMonth, clampedDay, base.hour, base.minute);
  }
}

class _ShelfDuration {
  final int hours;
  final int days;
  final int months;
  final int years;
  final String label;

  const _ShelfDuration({
    this.hours = 0,
    this.days = 0,
    this.months = 0,
    this.years = 0,
    required this.label,
  });
}
