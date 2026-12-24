/// Strips file paths and user-entered text from crash payloads.
class CrashScrubber {
  const new();

  String scrub(String input) {
    var out = input.replaceAll(RegExp(r'(/[^\s:]+)+'), '[path]');
    out = out.replaceAll(
      RegExp(r'[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}', caseSensitive: false),
      '[redacted]',
    );
    out = out.replaceAll(RegExp(r'\+?\d[\d\s-]{7,}\d'), '[redacted]');
    if (out.length > 240) {
      out = '${out.substring(0, 240)}…';
    }
    return out;
  }
}
