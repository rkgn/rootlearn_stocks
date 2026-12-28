import 'package:learning_engine/learning_engine.dart';
import 'package:test/test.dart';

void main() {
  const grader = DrillGrader();

  test('tap part grading matches the prototype labels', () {
    final hit = grader.gradeTapPart(target: 'lower', picked: 'lower');
    expect(hit.correct, isTrue);
    expect(hit.answerLabel, 'Lower wick');
    final miss = grader.gradeTapPart(target: 'lower', picked: 'body');
    expect(miss.correct, isFalse);
    expect(miss.answerLabel, 'Lower wick');
  });

  test('choice grading uses the correct option label', () {
    const options = <String>[
      'At the top of the body',
      'At the bottom of the body',
      'At the top of the upper wick',
    ];
    final hit = grader.gradeChoice(
      options: options,
      correctIndex: 1,
      picked: 1,
    );
    expect(hit.correct, isTrue);
    expect(hit.answerLabel, 'At the bottom of the body');
    final miss = grader.gradeChoice(
      options: options,
      correctIndex: 1,
      picked: 0,
    );
    expect(miss.correct, isFalse);
  });

  test('tap index honours the configured bar tolerance', () {
    expect(
      grader
          .gradeTapIndex(correctIndex: 6, picked: 6, answerLabel: 'The Hammer')
          .correct,
      isTrue,
    );
    expect(
      grader
          .gradeTapIndex(correctIndex: 6, picked: 7, answerLabel: 'The Hammer')
          .correct,
      isFalse,
    );
    expect(
      grader
          .gradeTapIndex(
            correctIndex: 6,
            picked: 7,
            answerLabel: 'The Hammer',
            tolerance: 1,
          )
          .correct,
      isTrue,
    );
  });

  test('only moves strictly inside one percent grade as Wait', () {
    for (final (exit, answer) in [
      (99.0, 'bearish'),
      (99.01, 'wait'),
      (100.0, 'wait'),
      (100.99, 'wait'),
      (101.0, 'bullish'),
    ]) {
      for (final pick in ['bullish', 'bearish', 'wait']) {
        final grade = grader.gradePredict(picked: pick, entry: 100, exit: exit);
        expect(grade.correct, pick == answer);
        expect(grade.answerLabel.toLowerCase(), answer);
      }
    }
  });

  test('lesson snapshot round-trips and clamps the restored step', () {
    const snapshot = LessonSnapshot(
      lessonId: 'm3-l1',
      stepIndex: 2,
      answers: <String, String>{'m3-l1-d1': 'correct'},
      pendingPick: 'lower',
      builderIndex: 18,
    );
    final restored = LessonSnapshot.fromJson(snapshot.toJson());
    expect(restored.lessonId, 'm3-l1');
    expect(restored.stepIndex, 2);
    expect(restored.pendingPick, 'lower');
    expect(restored.builderIndex, 18);
    expect(restored.scorePct(2), 50);
    expect(restoredStep(9, 4), 3);
    expect(restoredStep(-1, 4), 0);
  });
}
