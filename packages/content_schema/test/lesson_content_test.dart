import 'dart:convert';
import 'dart:io';

import 'package:content_schema/content_schema.dart';
import 'package:test/test.dart';

File asset(String relative) {
  final fromRoot = File(relative);
  if (fromRoot.existsSync()) return fromRoot;
  return File('../../$relative');
}

void main() {
  test('curriculum index totals 77 lessons and lists all M3 lessons', () {
    final json = contentMap(
      jsonDecode(asset('assets/content/curriculum.json').readAsStringSync()),
    );
    final parsed = parseCurriculumIndex(json);
    expect(parsed.issues, isEmpty);
    expect(parsed.index!.totalLessons, 77);
    final m3 = parsed.index!.modules.firstWhere((module) => module.id == 'M3');
    expect(m3.lessonCount, 4);
    expect(m3.lessonIds, <String>['m3-l1', 'm3-l2', 'm3-l3', 'm3-l4']);
  });

  test('M3 pack matches the approved prototype copy', () {
    final json = contentMap(
      jsonDecode(
        asset('assets/content/packs/phase1_core/m03.json').readAsStringSync(),
      ),
    );
    final parsed = parseModulePack(json);
    expect(parsed.issues, isEmpty);
    expect(parsed.pack!.lessons, hasLength(4));
    final lesson = parsed.pack!.lessons.first;
    expect(lesson.id, 'm3-l1');
    expect(lesson.title, 'OHLC anatomy (body vs wick)');
    expect(lesson.cards, hasLength(2));
    expect(lesson.cards.first.kind, 'sessionBuilder');
    expect(lesson.cards.first.seed, 5150);
    expect(lesson.drills, hasLength(2));
    expect(lesson.drills.first.type, 'TAP_PART');
    expect(lesson.drills.first.target, 'lower');
    expect(lesson.drills.last.type, 'CHOICE');
    expect(lesson.drills.last.correctIndex, 1);
    expect(parsed.pack!.lessons.map((item) => item.title), <String>[
      'OHLC anatomy (body vs wick)',
      'Momentum candles (Marubozu, Spinning Top, Doji)',
      'Reversal signals (Hammer, Shooting Star, Engulfing)',
      'Context beats single candles',
    ]);
    expect(parsed.pack!.lessons[2].drills.first.type, 'TAP_CHART');
    expect(parsed.pack!.lessons[2].drills.first.correctIndex, 6);
    expect(parsed.pack!.mastery, hasLength(6));
    expect(
      parsed.pack!.mastery.first.prompt,
      'On a red candle, where is the Close?',
    );
    expect(parsed.pack!.mastery.last.strip, 'support');
  });

  test('a replay requires a positive starting close and a later candle', () {
    final json = contentMap(
      jsonDecode(
        asset('assets/content/packs/phase1_core/m01.json').readAsStringSync(),
      ),
    );
    final lessons = json['lessons']! as List<Object?>;
    final drills =
        (lessons.first! as Map<String, Object?>)['drills']! as List<Object?>;
    final replay = drills.last! as Map<String, Object?>;
    final bars = replay['candles']! as List<Object?>;
    expect(parseModulePack(json).issues, isEmpty);
    replay['candles'] = [bars.first];
    expect(parseModulePack(json).pack, isNull);
    replay['candles'] = [
      <String, int>{'open': 0, 'high': 0, 'low': 0, 'close': 0},
      bars.last,
    ];
    expect(parseModulePack(json).pack, isNull);
  });

  test('invalid drill content is rejected', () {
    final parsed = parseModulePack(<String, Object?>{
      'moduleId': 'M3',
      'title': 'Reading Price & Candlesticks',
      'lessonCount': 4,
      'lessons': <Object?>[
        <String, Object?>{
          'id': 'bad',
          'index': 1,
          'title': 'Bad',
          'outcome': 'Bad',
          'cards': <Object?>[
            <String, Object?>{
              'id': 'c1',
              'kind': 'sessionBuilder',
              'kicker': 'BUILD',
              'title': 'Drag',
            },
          ],
          'drills': <Object?>[
            <String, Object?>{
              'id': 'd1',
              'type': 'CHOICE',
              'prompt': 'Where?',
              'why': 'Because',
              'options': <String>['A', 'B'],
              'correctIndex': 9,
            },
          ],
        },
      ],
    });
    expect(parsed.pack, isNull);
    expect(
      parsed.issues.any((issue) => issue.path.contains('correctIndex')),
      isTrue,
    );
  });
}
