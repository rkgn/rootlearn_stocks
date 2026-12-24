import 'package:flutter/material.dart';

/// Paints the brand mark from `assets/brand/logos/rootlearn-mark-tile.svg`.
/// Canvas drawing stays sharp at the small wordmark size used in the top bar.
class RlLogoPainter extends CustomPainter {
  const new({
    required this.tile,
    required this.tileFill,
    required this.tileStroke,
    required this.root,
    required this.deep,
    required this.brand,
    required this.soft,
    required this.highlight,
  });

  final bool tile;
  final Color tileFill;
  final Color tileStroke;
  final Color root;
  final Color deep;
  final Color brand;
  final Color soft;
  final Color highlight;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 64;
    canvas
      ..save()
      ..scale(scale);

    if (tile) {
      final tileRect = RRect.fromRectAndRadius(
        const Rect.fromLTWH(0.5, 0.5, 63, 63),
        const Radius.circular(16),
      );
      canvas
        ..drawRRect(tileRect, Paint()..color = tileFill)
        ..drawRRect(
          tileRect,
          Paint()
            ..color = tileStroke
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1,
        );
    }

    final gradient = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
        colors: <Color>[
          Color(0xFFD99A0E),
          Color(0xFFF5B820),
          Color(0xFFFFD15C),
        ],
        stops: <double>[0, 0.55, 1],
      ).createShader(const Rect.fromLTWH(0, 0, 64, 64))
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    Paint stroke(Color color, double width, {double opacity = 1}) {
      return Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
    }

    canvas
      ..drawLine(
        const Offset(10, 41),
        const Offset(54, 41),
        stroke(root, 1.6, opacity: 0.55),
      )
      ..drawPath(
        Path()
          ..moveTo(31, 41)
          ..cubicTo(30, 47, 26, 50, 20, 53),
        stroke(root, 2.8),
      )
      ..drawPath(
        Path()
          ..moveTo(31, 41)
          ..cubicTo(31, 47, 32, 51, 31, 56),
        stroke(deep, 2.8),
      )
      ..drawPath(
        Path()
          ..moveTo(31, 41)
          ..cubicTo(34, 46, 38, 49, 44, 51),
        stroke(root, 2.6),
      )
      ..drawPath(
        Path()
          ..moveTo(28, 47)
          ..cubicTo(25, 47, 23, 46, 21.5, 44.5),
        stroke(root, 1.8),
      )
      ..drawPath(
        Path()
          ..moveTo(31, 41)
          ..cubicTo(31, 36, 31.5, 32, 32.5, 27),
        gradient..strokeWidth = 3.2,
      )
      ..drawPath(
        Path()
          ..moveTo(32, 31)
          ..cubicTo(27, 30.5, 22.5, 27.5, 21, 22.5)
          ..cubicTo(26, 22.5, 30.5, 25.5, 32, 31)
          ..close(),
        Paint()..color = brand,
      )
      ..drawPath(
        Path()
          ..moveTo(9, 33)
          ..lineTo(17, 28)
          ..lineTo(22, 30.5)
          ..lineTo(29, 23)
          ..lineTo(35, 25.5)
          ..lineTo(43, 16),
        gradient..strokeWidth = 3.6,
      )
      ..drawPath(
        Path()
          ..moveTo(43, 16)
          ..cubicTo(44, 9.5, 49.5, 6, 56, 7)
          ..cubicTo(55.5, 13.5, 50.5, 17, 43, 16)
          ..close(),
        Paint()..color = soft,
      )
      ..drawCircle(const Offset(43, 16), 2.2, Paint()..color = highlight)
      ..restore();
  }

  @override
  bool shouldRepaint(covariant RlLogoPainter oldDelegate) {
    return oldDelegate.tile != tile ||
        oldDelegate.tileFill != tileFill ||
        oldDelegate.brand != brand;
  }
}

/// Brand colours used only by the logo painter.
abstract final class RlLogoPalette {
  static const Color root = Color(0xFFA87408);
  static const Color highlight = Color(0xFFFFF3C4);
}
