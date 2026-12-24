import 'package:flutter/material.dart';

import 'package:rootlearn_stocks/drills/mini_candle.dart';

class EngulfPair extends StatelessWidget {
  const new({
    this.bear = false,
    this.width = 52,
    this.height = 120,
    this.glow = false,
    this.dim = false,
    super.key,
  });

  final bool bear;
  final double width;
  final double height;
  final bool glow;
  final bool dim;

  @override
  Widget build(BuildContext context) {
    final first = bear
        ? (open: 100.0, high: 108.0, low: 99.0, close: 107.0)
        : (open: 107.0, high: 108.0, low: 99.0, close: 100.0);
    final second = bear
        ? (open: 109.0, high: 110.0, low: 96.0, close: 97.0)
        : (open: 98.0, high: 111.0, low: 97.0, close: 110.0);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        MiniCandle(
          open: first.open,
          high: first.high,
          low: first.low,
          close: first.close,
          width: width / 2,
          height: height,
          dim: dim,
        ),
        MiniCandle(
          open: second.open,
          high: second.high,
          low: second.low,
          close: second.close,
          width: width / 2,
          height: height,
          glow: glow,
          dim: dim,
        ),
      ],
    );
  }
}
