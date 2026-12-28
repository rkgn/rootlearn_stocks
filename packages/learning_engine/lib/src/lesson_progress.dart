/// Saved mid-lesson position. Restored after the app is killed or backgrounded.
class LessonSnapshot {
  const new({
    required this.lessonId,
    required this.stepIndex,
    required this.answers,
    this.predictions = const {},
    this.pendingPick,
    this.builderIndex = 0,
  });

  factory fromJson(Map<String, Object?> json) {
    Map<String, String> strings(Object? raw) {
      final values = <String, String>{};
      if (raw is Map) {
        raw.forEach((key, value) {
          if (value is String) values[key.toString()] = value;
        });
      }
      return values;
    }

    return LessonSnapshot(
      lessonId: json['lessonId'] as String? ?? '',
      stepIndex: json['stepIndex'] as int? ?? 0,
      answers: strings(json['answers']),
      predictions: strings(json['predictions']),
      pendingPick: json['pendingPick'] as String?,
      builderIndex: json['builderIndex'] as int? ?? 0,
    );
  }

  final String lessonId;
  final int stepIndex;
  final Map<String, String> answers;
  // Scores alone cannot restore which of the two incorrect options was picked.
  final Map<String, String> predictions;
  final String? pendingPick;
  final int builderIndex;

  Map<String, Object?> toJson() => <String, Object?>{
    'lessonId': lessonId,
    'stepIndex': stepIndex,
    'answers': answers,
    if (predictions.isNotEmpty) 'predictions': predictions,
    'pendingPick': pendingPick,
    'builderIndex': builderIndex,
  };

  int scorePct(int drillCount) {
    if (drillCount <= 0) return 0;
    final correct = answers.values.where((value) => value == 'correct').length;
    return ((correct / drillCount) * 100).round();
  }
}

/// Clamps a restored step onto the lesson.
int restoredStep(int saved, int stepCount) {
  if (stepCount <= 0) return 0;
  if (saved < 0) return 0;
  if (saved >= stepCount) return stepCount - 1;
  return saved;
}
