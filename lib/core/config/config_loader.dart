import 'dart:convert';

import 'package:content_schema/content_schema.dart';
import 'package:flutter/services.dart';

class ConfigLoader {
  const new();

  Future<AppConfig> load({
    AssetBundle? bundle,
    EnvironmentConfig? environment,
    Map<String, Object?>? bundledOverride,
    Map<String, Object?>? adsOverride,
    Map<String, Object?>? analyticsOverride,
    Map<String, Object?>? crashOverride,
  }) async {
    var config = AppConfig.defaults();
    final assets = bundle ?? rootBundle;
    config = await _mergeAsset(config, assets, 'assets/config/app_config.json');
    config = await _mergeNamed(
      config,
      assets,
      'assets/config/ads_config.json',
      'ads',
    );
    config = await _mergeNamed(
      config,
      assets,
      'assets/config/analytics_config.json',
      'analytics',
    );
    config = await _mergeNamed(
      config,
      assets,
      'assets/config/crash_config.json',
      'crash',
    );
    config = await _mergeNamed(
      config,
      assets,
      'assets/config/market_simulation_config.json',
      'marketSimulation',
    );
    if (bundledOverride != null) {
      config = AppConfig.mergeJson(config, bundledOverride);
    }
    if (adsOverride != null) {
      config = AppConfig.mergeJson(config, <String, Object?>{
        'ads': adsOverride,
      });
    }
    if (analyticsOverride != null) {
      config = AppConfig.mergeJson(config, <String, Object?>{
        'analytics': analyticsOverride,
      });
    }
    if (crashOverride != null) {
      config = AppConfig.mergeJson(config, <String, Object?>{
        'crash': crashOverride,
      });
    }
    // Remote manifest is feature-flagged off in v1.
    if (environment != null) {
      config = config.copyWith(environment: environment);
    }
    return config;
  }

  Future<AppConfig> _mergeAsset(
    AppConfig config,
    AssetBundle bundle,
    String path,
  ) async {
    try {
      final raw = await bundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return AppConfig.mergeJson(
          config,
          decoded.map((key, value) => MapEntry(key.toString(), value)),
        );
      }
    } on Object {
      return config;
    }
    return config;
  }

  Future<AppConfig> _mergeNamed(
    AppConfig config,
    AssetBundle bundle,
    String path,
    String key,
  ) async {
    try {
      final raw = await bundle.loadString(path);
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return AppConfig.mergeJson(config, <String, Object?>{
          key: decoded.map((k, v) => MapEntry(k.toString(), v)),
        });
      }
    } on Object {
      return config;
    }
    return config;
  }
}

EnvironmentConfig environmentFromDefines() {
  const name = String.fromEnvironment('ENV_NAME', defaultValue: 'dev');
  const logLevel = String.fromEnvironment('LOG_LEVEL', defaultValue: 'debug');
  const debugGallery = bool.fromEnvironment(
    'DEBUG_GALLERY',
    defaultValue: true,
  );
  const firebaseEnabled = bool.fromEnvironment('FIREBASE_ENABLED');
  return EnvironmentConfig.fromDefines(
    name: name,
    logLevel: logLevel,
    debugGallery: debugGallery,
    firebaseEnabled: firebaseEnabled,
  );
}
