import 'package:content_schema/src/json_read.dart';

class FeatureFlags {
  const new({
    required this.connectivityGate,
    required this.remoteContentManifest,
    required this.ads,
    required this.analytics,
    required this.crashReporting,
    required this.webFeatures,
    required this.reviewVault,
    required this.dailyChallenge,
    required this.debugGallery,
  });

  factory defaults() => const FeatureFlags(
    connectivityGate: true,
    remoteContentManifest: false,
    ads: false,
    analytics: true,
    crashReporting: true,
    webFeatures: false,
    reviewVault: true,
    dailyChallenge: true,
    debugGallery: false,
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    FeatureFlags fallback,
  ) {
    return FeatureFlags(
      connectivityGate: read.boolean(
        json,
        'connectivityGate',
        fallback.connectivityGate,
        path: 'flags.',
      ),
      remoteContentManifest: read.boolean(
        json,
        'remoteContentManifest',
        fallback.remoteContentManifest,
        path: 'flags.',
      ),
      ads: read.boolean(json, 'ads', fallback.ads, path: 'flags.'),
      analytics: read.boolean(
        json,
        'analytics',
        fallback.analytics,
        path: 'flags.',
      ),
      crashReporting: read.boolean(
        json,
        'crashReporting',
        fallback.crashReporting,
        path: 'flags.',
      ),
      webFeatures: read.boolean(
        json,
        'webFeatures',
        fallback.webFeatures,
        path: 'flags.',
      ),
      reviewVault: read.boolean(
        json,
        'reviewVault',
        fallback.reviewVault,
        path: 'flags.',
      ),
      dailyChallenge: read.boolean(
        json,
        'dailyChallenge',
        fallback.dailyChallenge,
        path: 'flags.',
      ),
      debugGallery: read.boolean(
        json,
        'debugGallery',
        fallback.debugGallery,
        path: 'flags.',
      ),
    );
  }

  final bool connectivityGate;
  final bool remoteContentManifest;
  final bool ads;
  final bool analytics;
  final bool crashReporting;
  final bool webFeatures;
  final bool reviewVault;
  final bool dailyChallenge;
  final bool debugGallery;
}
