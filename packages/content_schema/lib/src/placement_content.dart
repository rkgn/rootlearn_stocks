import 'package:content_schema/src/lesson_content.dart';

class PlacementQuestion {
  const new({
    required this.id,
    required this.area,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.why,
  });

  final String id;
  final String area;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String why;
}

class PlacementPack {
  const new({required this.questions});

  final List<PlacementQuestion> questions;
}

/// Parses the bundled 12-drill placement pack.
({PlacementPack? pack, List<ContentIssue> issues}) parsePlacementPack(
  Map<String, Object?> json,
) {
  final issues = <ContentIssue>[];
  final raw = json['questions'];
  if (raw is! List || raw.length != 12) {
    issues.add(
      const ContentIssue(
        path: 'questions',
        message: 'placement must contain 12 drills',
      ),
    );
    return (pack: null, issues: issues);
  }
  final questions = <PlacementQuestion>[];
  for (var i = 0; i < raw.length; i++) {
    final item = raw[i];
    if (item is! Map) {
      issues.add(
        ContentIssue(path: 'questions[$i]', message: 'expected an object'),
      );
      continue;
    }
    final map = item.map((key, value) => MapEntry(key.toString(), value));
    final id = map['id'];
    final area = map['area'];
    final prompt = map['prompt'];
    final why = map['why'];
    final correct = map['correctIndex'];
    final options = <String>[];
    final rawOptions = map['options'];
    if (rawOptions is List) {
      for (final option in rawOptions) {
        if (option is String) options.add(option);
      }
    }
    if (id is! String ||
        area is! String ||
        prompt is! String ||
        why is! String ||
        correct is! int ||
        correct < 0 ||
        correct >= options.length) {
      issues.add(
        ContentIssue(
          path: 'questions[$i]',
          message:
              'id, area, prompt, why, options and correctIndex are required',
        ),
      );
      continue;
    }
    questions.add(
      PlacementQuestion(
        id: id,
        area: area,
        prompt: prompt,
        options: options,
        correctIndex: correct,
        why: why,
      ),
    );
  }
  if (issues.isNotEmpty) return (pack: null, issues: issues);
  return (pack: PlacementPack(questions: questions), issues: issues);
}
