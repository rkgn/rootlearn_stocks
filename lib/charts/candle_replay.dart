import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

/// The reveal is a sequence of teaching steps, separate from visual easing.
/// Both practice and lessons use the same cadence and cancellation rules.
mixin CandleReplay<T extends StatefulWidget> on State<T> {
  Timer? _replayTimer;
  int _revealed = 0;

  int get revealed => _revealed;
  bool get replaying => _replayTimer != null;

  /// Called from the state change that locks in the answer.
  void startReplay(int count) {
    resetReplay();
    if (count <= 0) return;
    _replayTimer = Timer.periodic(context.rlMotion.chartReveal, (timer) {
      setState(() {
        _revealed++;
        if (_revealed == count) {
          timer.cancel();
          _replayTimer = null;
        }
      });
    });
  }

  void resetReplay() {
    _replayTimer?.cancel();
    _replayTimer = null;
    _revealed = 0;
  }

  @override
  void dispose() {
    resetReplay();
    super.dispose();
  }
}
