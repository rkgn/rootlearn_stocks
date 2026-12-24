/// Result of grading one drill answer.
class DrillGrade {
  const new({required this.correct, required this.answerLabel});

  final bool correct;
  final String answerLabel;
}

/// Grades the drill types used by module M3.
class DrillGrader {
  const new();

  DrillGrade gradeTapPart({required String target, required String picked}) {
    return DrillGrade(
      correct: picked == target,
      answerLabel: switch (target) {
        'upper' => 'Upper wick',
        'lower' => 'Lower wick',
        _ => 'Body',
      },
    );
  }

  DrillGrade gradeChoice({
    required List<String> options,
    required int correctIndex,
    required int picked,
  }) {
    final label = correctIndex >= 0 && correctIndex < options.length
        ? options[correctIndex]
        : '';
    return DrillGrade(correct: picked == correctIndex, answerLabel: label);
  }

  /// TAP_PATTERN / tap-candle. [tolerance] is in bars; prototype M3 drills use 0.
  DrillGrade gradeTapIndex({
    required int correctIndex,
    required int picked,
    required String answerLabel,
    int tolerance = 0,
  }) {
    return DrillGrade(
      correct: (picked - correctIndex).abs() <= tolerance,
      answerLabel: answerLabel,
    );
  }

  DrillGrade gradePredict({
    required String picked,
    required double entry,
    required double exit,
    double waitBand = 0.01,
  }) {
    final move = entry == 0 ? 0.0 : (exit - entry) / entry;
    final waited = move.abs() < waitBand;
    final wentUp = exit > entry;
    final correct = switch (picked) {
      'bullish' => wentUp && !waited,
      'bearish' => !wentUp && !waited,
      'wait' => waited,
      _ => false,
    };
    final label = waited
        ? 'Wait'
        : wentUp
        ? 'Bullish'
        : 'Bearish';
    return DrillGrade(correct: correct, answerLabel: label);
  }

  DrillGrade gradeSort({
    required Map<String, String> expected,
    required Map<String, String> picked,
    required int passThreshold,
  }) {
    var correctItems = 0;
    for (final entry in expected.entries) {
      if (picked[entry.key] == entry.value) correctItems += 1;
    }
    return DrillGrade(
      correct: correctItems >= passThreshold,
      answerLabel: '$correctItems of ${expected.length} placed correctly',
    );
  }

  DrillGrade gradeNumber({
    required double expected,
    required double picked,
    required double tolerancePct,
    required String answerLabel,
  }) {
    final ok = expected == 0
        ? picked.abs() <= tolerancePct
        : ((picked - expected).abs() / expected.abs()) <= tolerancePct;
    return DrillGrade(correct: ok, answerLabel: answerLabel);
  }

  DrillGrade gradeCorporateAction({
    required int expectedShares,
    required double expectedPrice,
    required double expectedValue,
    required int shares,
    required double price,
    required double value,
    required double priceTolerancePct,
  }) {
    final priceOk = expectedPrice == 0
        ? price.abs() <= priceTolerancePct
        : ((price - expectedPrice).abs() / expectedPrice.abs()) <=
              priceTolerancePct;
    final correct =
        shares == expectedShares &&
        priceOk &&
        (value - expectedValue).abs() < 0.51;
    return DrillGrade(
      correct: correct,
      answerLabel:
          '$expectedShares shares at ₹${expectedPrice.toStringAsFixed(2)}, value ₹${expectedValue.toStringAsFixed(0)}',
    );
  }
}
