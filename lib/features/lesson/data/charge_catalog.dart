import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:learning_engine/learning_engine.dart';

class ChargeCatalog {
  const new();

  static Map<String, ChargeSchedule>? _cache;
  static Future<Map<String, ChargeSchedule>>? _load;

  Future<ChargeSchedule> schedule(String id) async {
    final all = await schedules();
    return all[id] ?? all.values.first;
  }

  Future<Map<String, ChargeSchedule>> schedules() async {
    final cached = _cache;
    if (cached != null) return cached;
    return await (_load ??= _read());
  }

  Future<Map<String, ChargeSchedule>> _read() async {
    final raw = await rootBundle.loadString(
      'assets/content/shared/charges_in.json',
    );
    final decoded = jsonDecode(raw);
    final map = <String, ChargeSchedule>{};
    if (decoded is Map && decoded['schedules'] is List) {
      for (final item in decoded['schedules'] as List<dynamic>) {
        if (item is! Map) continue;
        final schedule = ChargeSchedule.fromJson(
          item.map((key, value) => MapEntry(key.toString(), value as Object?)),
        );
        map[schedule.id] = schedule;
      }
    }
    _cache = map;
    return map;
  }
}
