import 'dart:io';

/// Fails CI when widgets hardcode colours, font sizes, durations or vendor SDKs.
void main() {
  final root = Directory.current;
  final violations = <String>[];

  final uiRoots = <String>[
    'lib/features',
    'lib/ui',
    'lib/charts',
    'lib/drills',
  ];
  final colorOrType = RegExp(
    r'Color\(0x|\bColors\.|fontSize:\s*[0-9]|Duration\(|EdgeInsets\.(all|symmetric|only|fromLTRB)\(\s*[0-9]',
  );
  for (final folder in uiRoots) {
    final dir = Directory('${root.path}/$folder');
    if (!dir.existsSync()) continue;
    for (final file in dir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('.dart')) continue;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) continue;
        if (colorOrType.hasMatch(line)) {
          violations.add('${file.path}:${i + 1}: $line');
        }
      }
    }
  }

  final vendor = RegExp(
    r'''import\s+['"]package:(firebase_|google_mobile_ads|applovin_|unity_levelplay|sentry_|posthog_)''',
  );
  final lib = Directory('${root.path}/lib');
  for (final file in lib.listSync(recursive: true).whereType<File>()) {
    if (!file.path.endsWith('.dart')) continue;
    final allowed =
        file.path.contains('/adapters/') ||
        file.path.endsWith('/app/providers.dart');
    if (allowed) continue;
    final lines = file.readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      if (vendor.hasMatch(lines[i])) {
        violations.add(
          '${file.path}:${i + 1}: vendor SDK import outside adapters',
        );
      }
    }
  }

  if (violations.isNotEmpty) {
    stderr.writeln('Hardcoded-value / vendor-SDK check failed:');
    violations.forEach(stderr.writeln);
    exit(1);
  }
  stdout.writeln('Hardcoded-value and vendor-SDK checks passed.');
}
