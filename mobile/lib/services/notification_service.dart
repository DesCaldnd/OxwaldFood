import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import 'package:oxwaldfood/core/models/inventory_models.dart';

class NotificationService {
  static const int _dailyExpiryId = 1001;
  static const int _shoppingBaseId = 2000;

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  final bool enabled;
  bool _initialized = false;

  NotificationService({this.enabled = true});

  Future<void> init() async {
    if (!enabled || _initialized) return;
    if (kIsWeb) return;
    try {
      tz_data.initializeTimeZones();
      const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const initSettings = InitializationSettings(android: androidSettings);
      await _plugin.initialize(initSettings);

      final androidImpl = _plugin
          .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await androidImpl?.requestNotificationsPermission();
      _initialized = true;
    } catch (_) {
      // Safe fallback in headless/test environments without Android plugin host
      _initialized = false;
    }
  }

  /// Schedules a daily expiry summary push notification at [timeHHMM] (default 19:00).
  Future<void> scheduleDailyExpirySummary({
    required List<InventoryUnitModel> units,
    String timeHHMM = '19:00',
  }) async {
    if (!enabled || !_initialized) return;
    try {
      await _plugin.cancel(_dailyExpiryId);
      final now = DateTime.now();
      final active = units.where((u) => u.status == UnitStatusType.inStock).toList();
      final urgent = active.where((u) => u.effectiveExpiresAt.difference(now).inHours <= 24).length;
      final soon = active.where((u) {
        final hrs = u.effectiveExpiresAt.difference(now).inHours;
        return hrs > 24 && hrs <= 72;
      }).length;

      if (urgent == 0 && soon == 0) return;

      final parts = _parseTime(timeHHMM, defaultHour: 19, defaultMinute: 0);
      final scheduled = _nextInstanceOfTime(parts.$1, parts.$2);

      final body = urgent > 0
          ? 'Срочно (≤ 1 дня): $urgent шт. Скоро истекают (≤ 3 дней): $soon шт. Проверьте холодильник!'
          : 'Скоро истекает срок годности у $soon продуктов (≤ 3 дней).';

      await _plugin.zonedSchedule(
        _dailyExpiryId,
        'OxwaldFood — проверка свежести',
        body,
        scheduled,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'oxwaldfood_expiry_daily',
            'Сроки годности продуктов',
            channelDescription: 'Ежедневная сводка по истекающим продуктам',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (_) {
      // Ignore scheduling errors on unsupported platforms
    }
  }

  /// Schedules recurring weekly push reminders for shopping lists using bitmask (bit 0=Mon..bit 6=Sun).
  Future<void> scheduleShoppingReminders(List<ShoppingListModel> lists) async {
    if (!enabled || !_initialized) return;
    try {
      // Clear previous shopping reminder slots (up to 10 lists × 7 days)
      for (int i = 0; i < 70; i++) {
        await _plugin.cancel(_shoppingBaseId + i);
      }

      for (int listIdx = 0; listIdx < lists.length && listIdx < 10; listIdx++) {
        final list = lists[listIdx];
        if (list.reminderDaysMask == 0) continue;

        final parts = _parseTime(list.reminderTime, defaultHour: 11, defaultMinute: 0);
        final uncheckedCount = list.uncheckedItems.length;
        final body = uncheckedCount > 0
            ? 'В списке «${list.title}» $uncheckedCount позиций к покупке.'
            : 'Пора проверить список покупок «${list.title}».';

        for (int bit = 0; bit < 7; bit++) {
          if ((list.reminderDaysMask & (1 << bit)) == 0) continue;
          final weekday = bit + 1; // DateTime.monday == 1 ... DateTime.sunday == 7
          final nextTime = _nextInstanceOfWeekdayTime(weekday, parts.$1, parts.$2);
          final notifId = _shoppingBaseId + listIdx * 7 + bit;

          await _plugin.zonedSchedule(
            notifId,
            '🛒 Напоминание о покупках',
            body,
            nextTime,
            const NotificationDetails(
              android: AndroidNotificationDetails(
                'oxwaldfood_shopping_weekly',
                'Списки покупок',
                channelDescription: 'Еженедельные напоминания по спискам покупок',
                importance: Importance.defaultImportance,
                priority: Priority.defaultPriority,
              ),
            ),
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
            matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
          );
        }
      }
    } catch (_) {
      // Ignore scheduling errors on unsupported platforms
    }
  }

  (int, int) _parseTime(String hhmm, {required int defaultHour, required int defaultMinute}) {
    final segments = hhmm.split(':');
    if (segments.length != 2) return (defaultHour, defaultMinute);
    final h = int.tryParse(segments[0]) ?? defaultHour;
    final m = int.tryParse(segments[1]) ?? defaultMinute;
    return (h.clamp(0, 23), m.clamp(0, 59));
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  tz.TZDateTime _nextInstanceOfWeekdayTime(int weekday, int hour, int minute) {
    var scheduled = _nextInstanceOfTime(hour, minute);
    while (scheduled.weekday != weekday) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
