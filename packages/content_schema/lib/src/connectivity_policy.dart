import 'package:content_schema/src/json_read.dart';

enum ConnectivityGatePolicy { required, warnOnly, off }

class ConnectivityPolicy {
  const new({
    required this.policy,
    required this.probeUrl,
    required this.timeoutMs,
    required this.gracePeriodMs,
    required this.recheckIntervalMs,
  });

  factory defaults() => const ConnectivityPolicy(
    policy: ConnectivityGatePolicy.required,
    probeUrl: 'https://www.gstatic.com/generate_204',
    timeoutMs: 4000,
    gracePeriodMs: 5000,
    recheckIntervalMs: 4000,
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    ConnectivityPolicy fallback,
  ) {
    final policyName = read.string(
      json,
      'policy',
      fallback.policy.name,
      path: 'connectivity.',
      allowed: const {'required', 'warnOnly', 'off'},
    );
    return ConnectivityPolicy(
      policy: ConnectivityGatePolicy.values.firstWhere(
        (value) => value.name == policyName,
        orElse: () => fallback.policy,
      ),
      probeUrl: read.string(
        json,
        'probeUrl',
        fallback.probeUrl,
        path: 'connectivity.',
      ),
      timeoutMs: read.integer(
        json,
        'timeoutMs',
        fallback.timeoutMs,
        path: 'connectivity.',
        min: 500,
        max: 30000,
      ),
      gracePeriodMs: read.integer(
        json,
        'gracePeriodMs',
        fallback.gracePeriodMs,
        path: 'connectivity.',
        min: 0,
        max: 60000,
      ),
      recheckIntervalMs: read.integer(
        json,
        'recheckIntervalMs',
        fallback.recheckIntervalMs,
        path: 'connectivity.',
        min: 1000,
        max: 60000,
      ),
    );
  }

  final ConnectivityGatePolicy policy;
  final String probeUrl;
  final int timeoutMs;
  final int gracePeriodMs;
  final int recheckIntervalMs;
}
