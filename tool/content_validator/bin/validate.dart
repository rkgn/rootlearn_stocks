import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';

void main() {
  final config = AppConfig.defaults();
  if (config.curriculum.totalLessons != 77) {
    stderr.writeln('Curriculum lesson count must be 77');
    exit(1);
  }

  const files = <String>[
    'assets/config/app_config.json',
    'assets/config/ads_config.json',
    'assets/config/analytics_config.json',
    'assets/config/crash_config.json',
    'assets/config/market_simulation_config.json',
    'assets/tokens/design_tokens.json',
    'assets/content/curriculum.json',
    'assets/content/packs/phase1_core/m03.json',
    'assets/content/packs/phase1_core/m01.json',
    'assets/content/placement.json',
    'assets/content/shared/charges_in.json',
  ];
  for (final path in files) {
    final file = File(path);
    if (!file.existsSync()) {
      stderr.writeln('Missing $path');
      exit(1);
    }
    jsonDecode(file.readAsStringSync());
  }

  final bundled = jsonDecode(
    File('assets/config/app_config.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  var merged = AppConfig.mergeJson(
    AppConfig.defaults(),
    bundled.map((key, value) => MapEntry(key, value as Object?)),
  );
  final market = jsonDecode(
    File('assets/config/market_simulation_config.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  merged = AppConfig.mergeJson(merged, <String, Object?>{
    'marketSimulation': market.map(
      (key, value) => MapEntry(key, value as Object?),
    ),
  });
  if (merged.curriculum.totalLessons != 77) {
    stderr.writeln('Bundled curriculum lesson count must be 77');
    exit(1);
  }
  final m4 = merged.curriculum.modules.where((module) => module.id == 'M4');
  if (m4.isEmpty || m4.first.lessonCount != 4) {
    stderr.writeln('M4 Volume & Conviction must have 4 lessons');
    exit(1);
  }
  if (merged.marketSimulation.tickSize != 0.05 ||
      merged.marketSimulation.riskFreeRate != 0.065) {
    stderr.writeln(
      'Market simulation defaults must keep the ₹0.05 tick and 6.5% rate',
    );
    exit(1);
  }

  final curriculum = parseCurriculumIndex(
    contentMap(
      jsonDecode(File('assets/content/curriculum.json').readAsStringSync()),
    ),
  );
  if (curriculum.index == null) {
    stderr.writeln('Curriculum index failed validation:');
    curriculum.issues.forEach(stderr.writeln);
    exit(1);
  }
  final pack = parseModulePack(
    contentMap(
      jsonDecode(
        File('assets/content/packs/phase1_core/m03.json').readAsStringSync(),
      ),
    ),
  );
  if (pack.pack == null) {
    stderr.writeln('M3 lesson pack failed validation:');
    pack.issues.forEach(stderr.writeln);
    exit(1);
  }
  if (pack.pack!.lessons.length != 4) {
    stderr.writeln('M3 pack must contain all 4 lessons');
    exit(1);
  }
  final lesson = pack.pack!.lessons.where((item) => item.id == 'm3-l1');
  if (lesson.isEmpty || lesson.first.cards.length != 2) {
    stderr.writeln('M3 lesson 1 must be authored and playable');
    exit(1);
  }
  if (pack.pack!.mastery.length != 6) {
    stderr.writeln('M3 mastery check must contain 6 questions');
    exit(1);
  }
  final m1 = parseModulePack(
    contentMap(
      jsonDecode(
        File('assets/content/packs/phase1_core/m01.json').readAsStringSync(),
      ),
    ),
  );
  if (m1.pack == null) {
    stderr.writeln('M1 lesson pack failed validation:');
    m1.issues.forEach(stderr.writeln);
    exit(1);
  }
  if (m1.pack!.lessons.length != 12) {
    stderr.writeln('M1 pack must contain all 12 lessons');
    exit(1);
  }
  if (m1.pack!.mastery.length != 10 || m1.pack!.passScore != 8) {
    stderr.writeln('M1 mastery check must contain 10 questions and pass at 8');
    exit(1);
  }
  final placement = parsePlacementPack(
    contentMap(
      jsonDecode(File('assets/content/placement.json').readAsStringSync()),
    ),
  );
  if (placement.pack == null) {
    stderr.writeln('Placement pack failed validation:');
    placement.issues.forEach(stderr.writeln);
    exit(1);
  }
  stdout.writeln(
    'Content validator: config, curriculum index, M1, M3 and placement OK.',
  );
}
