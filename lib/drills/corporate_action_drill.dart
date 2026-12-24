import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:learning_engine/learning_engine.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';

class CorporateActionDrill extends StatefulWidget {
  const new({
    required this.drill,
    required this.locked,
    required this.onSubmit,
    super.key,
  });

  final LessonDrill drill;
  final bool locked;
  final ValueChanged<String> onSubmit;

  @override
  State<CorporateActionDrill> createState() => _CorporateActionDrillState();
}

class _CorporateActionDrillState extends State<CorporateActionDrill> {
  final _shares = TextEditingController();
  final _price = TextEditingController();
  final _value = TextEditingController();

  @override
  void initState() {
    super.initState();
    _shares.addListener(_refresh);
    _price.addListener(_refresh);
    _value.addListener(_refresh);
  }

  @override
  void dispose() {
    _shares.dispose();
    _price.dispose();
    _value.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  bool get _ready =>
      _shares.text.trim().isNotEmpty &&
      _price.text.trim().isNotEmpty &&
      _value.text.trim().isNotEmpty;

  void _apply() {
    if (widget.locked || !_ready) return;
    widget.onSubmit(
      '${_shares.text.trim()}|${_price.text.trim()}|${_value.text.trim()}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final drill = widget.drill;
    final shares = drill.holdingShares ?? 0;
    final price = drill.holdingPrice ?? 0;
    final result = applyCorporateAction(
      shares: shares,
      price: price,
      kind: drill.eventKind ?? 'SPLIT',
      from: drill.eventFrom ?? 1,
      to: drill.eventTo ?? 1,
      dividendPerShare: drill.dividendPerShare ?? 0,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${drill.holdingSymbol ?? 'APEXIND (SIM)'} · $shares shares at ₹${price.toStringAsFixed(2)} · value ₹${(shares * price).toStringAsFixed(0)}',
          style: context.rlText.titleSm,
        ),
        SizedBox(height: context.rlSpacing.sm),
        Text(
          _eventLabel(drill),
          style: context.rlText.bodySm.copyWith(color: colors.textSecondary),
        ),
        SizedBox(height: context.rlSpacing.md),
        Text(
          'Predict the new share count, price and holding value, then apply the event.',
          style: context.rlText.caption.copyWith(color: colors.textMuted),
        ),
        SizedBox(height: context.rlSpacing.md),
        _field(context, _shares, 'Shares after the event'),
        SizedBox(height: context.rlSpacing.sm),
        _field(context, _price, 'Price after the event (₹)'),
        SizedBox(height: context.rlSpacing.sm),
        _field(context, _value, 'Holding value after the event (₹)'),
        if (widget.locked) ...[
          SizedBox(height: context.rlSpacing.sm),
          Text(
            'After the event: ${result.shares} shares at ₹${result.price.toStringAsFixed(2)}, holding value ₹${result.value.toStringAsFixed(0)}${result.cash > 0 ? ', cash ₹${result.cash.toStringAsFixed(0)}' : ''}.',
            style: context.rlText.bodySm.copyWith(color: colors.brandSoft),
          ),
        ],
        SizedBox(height: context.rlSpacing.md),
        RlPrimaryButton(
          label: 'Apply the event',
          enabled: !widget.locked && _ready,
          onPressed: !widget.locked && _ready ? _apply : null,
        ),
      ],
    );
  }

  Widget _field(
    BuildContext context,
    TextEditingController controller,
    String label,
  ) {
    return TextField(
      controller: controller,
      enabled: !widget.locked,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: context.rlText.body,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: context.rlText.caption.copyWith(
          color: context.rlColors.textSecondary,
        ),
      ),
    );
  }

  String _eventLabel(LessonDrill drill) {
    switch (drill.eventKind) {
      case 'BONUS':
        return 'Event: ${drill.eventFrom}:${drill.eventTo} bonus';
      case 'DIVIDEND':
        return 'Event: ₹${drill.dividendPerShare?.toStringAsFixed(0)} dividend';
      default:
        return 'Event: ${drill.eventFrom}:${drill.eventTo} split';
    }
  }
}
