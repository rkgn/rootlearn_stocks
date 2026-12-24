import 'package:content_schema/content_schema.dart';
import 'package:flutter/material.dart';
import 'package:learning_engine/learning_engine.dart';

import 'package:rootlearn_stocks/core/theme/rl_theme.dart';
import 'package:rootlearn_stocks/ui/rl_buttons.dart';

class ChargesCalculatorDrill extends StatefulWidget {
  const new({
    required this.drill,
    required this.schedule,
    required this.locked,
    required this.onSubmit,
    super.key,
  });

  final LessonDrill drill;
  final ChargeSchedule schedule;
  final bool locked;
  final ValueChanged<String> onSubmit;

  @override
  State<ChargesCalculatorDrill> createState() => _ChargesCalculatorDrillState();
}

class _ChargesCalculatorDrillState extends State<ChargesCalculatorDrill> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.rlColors;
    final drill = widget.drill;
    const calc = ChargeCalculator();
    final buy = drill.buyPrice ?? 0;
    final qty = drill.quantity ?? 0;
    final askingBreakeven = drill.ask == 'BREAKEVEN_SELL_PRICE';
    final sell = askingBreakeven ? buy : (drill.sellPrice ?? buy);
    final breakdown = calc.roundTrip(
      schedule: widget.schedule,
      buyPrice: buy,
      sellPrice: sell,
      quantity: qty,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(context.rlRadii.lg),
            border: Border.all(color: colors.borderStrong),
          ),
          child: Padding(
            padding: EdgeInsets.all(context.rlSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${drill.mode ?? 'DELIVERY'} · $qty shares',
                  style: context.rlText.overline.copyWith(
                    color: colors.brandSoft,
                  ),
                ),
                SizedBox(height: context.rlSpacing.xs),
                Text(
                  askingBreakeven
                      ? 'Buy ₹${buy.toStringAsFixed(2)} · sell price still unknown'
                      : 'Buy ₹${buy.toStringAsFixed(2)} · Sell ₹${sell.toStringAsFixed(2)}',
                  style: context.rlText.titleSm,
                ),
                if (askingBreakeven) ...[
                  SizedBox(height: context.rlSpacing.xs),
                  Text(
                    'Charges below assume a flat round trip at the buy price. Breakeven sits above that.',
                    style: context.rlText.caption.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
                SizedBox(height: context.rlSpacing.sm),
                _line(context, 'Brokerage', breakdown.brokerage),
                _line(context, 'STT', breakdown.stt),
                _line(context, 'Exchange', breakdown.exchange),
                _line(context, 'SEBI', breakdown.sebi),
                _line(context, 'Stamp duty', breakdown.stamp),
                _line(context, 'GST', breakdown.gst),
                _line(context, 'DP charges', breakdown.dp),
                _line(context, 'Total charges', breakdown.total),
              ],
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.md),
        TextField(
          controller: _controller,
          enabled: !widget.locked,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: context.rlText.body,
          decoration: InputDecoration(
            labelText: 'Breakeven sell price (₹)',
            labelStyle: context.rlText.caption.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
        SizedBox(height: context.rlSpacing.md),
        RlPrimaryButton(
          label: 'Check price',
          enabled: !widget.locked,
          onPressed: widget.locked
              ? null
              : () => widget.onSubmit(_controller.text.trim()),
        ),
      ],
    );
  }

  Widget _line(BuildContext context, String label, double value) {
    return Padding(
      padding: EdgeInsets.only(top: context.rlSpacing.xxs),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.rlText.caption)),
          Text('₹${value.toStringAsFixed(2)}', style: context.rlText.numberSm),
        ],
      ),
    );
  }
}
