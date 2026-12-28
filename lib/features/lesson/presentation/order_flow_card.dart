import 'dart:async';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/core/theme/rl_motion.dart';
import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';

class OrderFlowCard extends StatefulWidget {
  const new({required this.card, super.key});

  final LessonCard card;

  @override
  State<OrderFlowCard> createState() => _OrderFlowCardState();
}

class _OrderFlowCardState extends State<OrderFlowCard> {
  static const _labels = <String>[
    'Order placed',
    'Sent to exchange',
    'Matched with seller',
    'Settled T+1',
  ];
  static const _nodes = <(String, String)>[
    ('You', 'Tap Buy'),
    ('Broker', 'Sends order'),
    ('Exchange', 'NSE / BSE'),
    ('Seller', 'Matched'),
  ];

  var _step = 0;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _start();
  }

  void _start() {
    _timer?.cancel();
    if (RLMotion.reduced(context)) {
      _step = 3;
      return;
    }
    _timer = Timer.periodic(RLMotion.orderFlowStep, (_) {
      if (!mounted) return;
      if (_step >= 3) {
        _timer?.cancel();
        return;
      }
      setState(() => _step += 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.card.body != null)
          Text(
            widget.card.body!,
            style: context.rlText.bodySm.copyWith(color: colors.textSecondary),
          ),
        SizedBox(height: context.rlSpacing.lg),
        Row(
          children: [
            for (var i = 0; i < _nodes.length; i++) ...[
              if (i > 0)
                Expanded(
                  child: AnimatedContainer(
                    duration: RLMotion.respectMotion(
                      context,
                      context.rlMotion.medium,
                    ),
                    height: context.rlSpacing.xxs,
                    color: _step >= i ? colors.brand : colors.borderStrong,
                  ),
                ),
              _Node(label: _nodes[i].$1, sub: _nodes[i].$2, active: _step >= i),
            ],
          ],
        ),
        SizedBox(height: context.rlSpacing.md),
        Row(
          children: [
            for (var i = 0; i < _labels.length; i++)
              Expanded(
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: RLMotion.respectMotion(
                        context,
                        context.rlMotion.medium,
                      ),
                      height: context.rlSpacing.xxs + context.rlSpacing.xxs,
                      decoration: BoxDecoration(
                        color: _step >= i ? colors.brand : colors.borderSubtle,
                        borderRadius: context.rlRadii.pillRadius,
                      ),
                    ),
                    SizedBox(height: context.rlSpacing.xs),
                    Text(
                      _labels[i],
                      textAlign: TextAlign.center,
                      style: context.rlText.lessonStatus.copyWith(
                        color: _step >= i
                            ? colors.textPrimary
                            : colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SizedBox(height: context.rlSpacing.md),
        Text(
          _step >= 3
              ? 'Matched. Shares reach your demat account on T+1 (next working day).'
              : 'The exchange matches your order with a seller at the best price.',
          style: context.rlText.caption.copyWith(
            color: _step >= 3 ? colors.brandSoft : colors.textMuted,
          ),
        ),
        SizedBox(height: context.rlSpacing.md),
        RlSecondaryButton(
          label: 'Replay the flow',
          onPressed: () {
            setState(() => _step = 0);
            _start();
          },
        ),
      ],
    );
  }
}

class _Node extends StatelessWidget {
  const new({required this.label, required this.sub, required this.active});

  final String label;
  final String sub;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    return Column(
      children: [
        AnimatedContainer(
          duration: RLMotion.respectMotion(context, context.rlMotion.medium),
          width: context.rlSpacing.giant,
          height: context.rlSpacing.giant,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? colors.brandOverlaySubtle : colors.surface,
            shape: BoxShape.circle,
            border: Border.all(
              color: active ? colors.brand : colors.borderStrong,
            ),
          ),
          child: Text(
            label.substring(0, 1),
            style: context.rlText.label.copyWith(
              color: active ? colors.brandSoft : colors.textMuted,
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.xs),
        Text(label, style: context.rlText.caption),
        Text(
          sub,
          style: context.rlText.micro.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }
}
