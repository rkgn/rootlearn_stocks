/// Indian grouping used on the prototype chart axis and last-price badge.
String formatChartPrice(double value, {int decimals = 0}) {
  final negative = value < 0;
  final fixed = value.abs().toStringAsFixed(decimals);
  final parts = fixed.split('.');
  final whole = parts.first;
  final buffer = StringBuffer();
  if (whole.length <= 3) {
    buffer.write(whole);
  } else {
    final head = whole.substring(0, whole.length - 3);
    final tail = whole.substring(whole.length - 3);
    final grouped = StringBuffer();
    for (var i = 0; i < head.length; i++) {
      final remaining = head.length - i;
      grouped.write(head[i]);
      if (remaining > 1 && remaining.isOdd) grouped.write(',');
    }
    buffer
      ..write(grouped)
      ..write(',')
      ..write(tail);
  }
  if (decimals > 0) {
    buffer
      ..write('.')
      ..write(parts[1]);
  }
  return negative ? '-$buffer' : buffer.toString();
}
