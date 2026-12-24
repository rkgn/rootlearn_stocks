/// Saved mid-lesson position. Restored after the app is killed or backgrounded.
class LessonSnapshot {
  const new({
    required this.lessonId,
    required this.stepIndex,
    required this.answers,
    this.pendingPick,
    this.builderIndex = 0,
  });

  factory fromJson(Map<String, Object?> json) {
    final rawAnswers = json['answers'];
    final answers = <String, String>{};
    if (rawAnswers is Map) {
      rawAnswers.forEach((key, value) {
        if (value is String) answers[key.toString()] = value;
      });
    }
    return LessonSnapshot(
      lessonId: json['lessonId'] as String? ?? '',
      stepIndex: json['stepIndex'] as int? ?? 0,
      answers: answers,
      pendingPick: json['pendingPick'] as String?,
      builderIndex: json['builderIndex'] as int? ?? 0,
    );
  }

  final String lessonId;
  final int stepIndex;
  final Map<String, String> answers;
  final String? pendingPick;
  final int builderIndex;

  Map<String, Object?> toJson() => <String, Object?>{
    'lessonId': lessonId,
    'stepIndex': stepIndex,
    'answers': answers,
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
