import 'dart:convert';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/services.dart';

/// Loads bundled lesson JSON. Remote packs stay off in v1.
class LessonCatalog {
  const new();

  static final Map<String, ModulePack> _packs = <String, ModulePack>{};
  static final Map<String, Future<ModulePack?>> _packLoads =
      <String, Future<ModulePack?>>{};
  static CurriculumIndex? _curriculum;
  static Future<CurriculumIndex?>? _curriculumLoad;

  static const _files = <String, String>{
    'M1': 'assets/content/packs/phase1_core/m01.json',
    'M3': 'assets/content/packs/phase1_core/m03.json',
  };

  Future<LessonContent?> lesson(String lessonId) async {
    for (final moduleId in _files.keys) {
      final pack = await modulePack(moduleId);
      if (pack == null) continue;
      for (final lesson in pack.lessons) {
        if (lesson.id == lessonId) return lesson;
      }
    }
    return null;
  }

  Future<ModulePack?> modulePack(String moduleId) async {
    final path = _files[moduleId];
    if (path == null) return null;
    final cached = _packs[moduleId];
    if (cached != null) return cached;
    return await (_packLoads[moduleId] ??= _readPack(moduleId, path));
  }

  Future<ModulePack?> _readPack(String moduleId, String path) async {
    final raw = await rootBundle.loadString(path);
    final parsed = parseModulePack(contentMap(jsonDecode(raw)));
    final pack = parsed.pack;
    if (pack != null) _packs[moduleId] = pack;
    return pack;
  }

  Future<CurriculumIndex?> curriculum() async {
    final cached = _curriculum;
    if (cached != null) return cached;
    return await (_curriculumLoad ??= _readCurriculum());
  }

  Future<CurriculumIndex?> _readCurriculum() async {
    final raw = await rootBundle.loadString('assets/content/curriculum.json');
    final index = parseCurriculumIndex(contentMap(jsonDecode(raw))).index;
    _curriculum = index;
    return index;
  }
}
