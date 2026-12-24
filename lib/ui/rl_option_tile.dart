import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_radii.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';

enum RlOptionState { idle, correct, wrong, dimmed }

class RlOptionTile extends StatefulWidget {
  const new({required this.label, required this.state, this.onTap, super.key});

  final String label;
  final RlOptionState state;
  final VoidCallback? onTap;

  @override
  State<RlOptionTile> createState() => _RlOptionTileState();
}

class _RlOptionTileState extends State<RlOptionTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shake;

  @override
  void initState() {
    super.initState();
    _shake = AnimationController(vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _shake.duration = context.rlMotion.shake;
  }

  @override
  void didUpdateWidget(covariant RlOptionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state == RlOptionState.wrong &&
        oldWidget.state != RlOptionState.wrong) {
      if (RLMotion.reduced(context)) {
        _shake.value = 1;
      } else {
        _shake.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  double _shakeOffset(double t) {
    if (t <= 0 || t >= 1) return 0;
    if (t < 0.2) return -4 * (t / 0.2);
    if (t < 0.4) return -4 + 8 * ((t - 0.2) / 0.2);
    if (t < 0.6) return 4 - 7 * ((t - 0.4) / 0.2);
    if (t < 0.8) return -3 + 5 * ((t - 0.6) / 0.2);
    return 2 - 2 * ((t - 0.8) / 0.2);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final answered = widget.state != RlOptionState.idle;
    final correct = widget.state == RlOptionState.correct;
    final wrong = widget.state == RlOptionState.wrong;
    final dimmed = widget.state == RlOptionState.dimmed;
    final border = correct
        ? colors.brandBright
        : wrong
        ? colors.feedbackWrong
        : colors.borderStrong;
    final fill = correct
        ? colors.feedbackCorrectOverlay
        : wrong
        ? colors.feedbackWrongOverlay
        : colors.surfaceSubtle;

    return Semantics(
      button: !answered,
      label: widget.label,
      child: AnimatedBuilder(
        animation: _shake,
        builder: (context, child) {
          final dx = RLMotion.reduced(context)
              ? 0.0
              : _shakeOffset(_shake.value);
          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: Opacity(
          opacity: dimmed ? RLComponents.optionTileDimOthers : 1,
          child: GestureDetector(
            onTap: answered
                ? null
                : () {
                    unawaited(HapticFeedback.selectionClick());
                    widget.onTap?.call();
                  },
            child: AnimatedContainer(
              duration: RLMotion.respectMotion(
                context,
                context.rlMotion.standard,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: RLComponents.optionTilePadH,
                vertical: RLComponents.optionTilePadV,
              ),
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(context.rlRadii.xl),
                border: Border.all(
                  color: border,
                  width: RLComponents.optionTileBorderWidth,
                ),
                boxShadow: correct ? context.rlShadows.correctGlow : null,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.label,
                      style: context.rlText.bodySm.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  if (correct)
                    Text(
                      '✓',
                      style: context.rlText.label.copyWith(
                        color: colors.brandSoft,
                      ),
                    ),
                  if (wrong)
                    Text(
                      '✕',
                      style: context.rlText.label.copyWith(
                        color: colors.feedbackWrong,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RlOptionList extends StatelessWidget {
  const new({
    required this.options,
    required this.correctIndex,
    required this.pickedIndex,
    required this.onPick,
    super.key,
  });

  final List<String> options;
  final int correctIndex;
  final int? pickedIndex;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) SizedBox(height: context.rlSpacing.sm),
          RlOptionTile(
            label: options[i],
            state: _stateFor(i),
            onTap: () => onPick(i),
          ),
        ],
      ],
    );
  }

  RlOptionState _stateFor(int index) {
    if (pickedIndex == null) return RlOptionState.idle;
    if (index == correctIndex) return RlOptionState.correct;
    if (index == pickedIndex) return RlOptionState.wrong;
    return RlOptionState.dimmed;
  }
}
