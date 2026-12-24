import 'package:content_schema/src/json_read.dart';

class AppSettings {
  const new({
    required this.appName,
    required this.packageId,
    required this.locale,
    required this.currencySymbol,
    required this.themeMode,
    required this.contentPackIds,
  });

  factory defaults() => const AppSettings(
    appName: 'RootLearn – Stocks',
    packageId: 'com.rootlearn.stocks',
    locale: 'en-IN',
    currencySymbol: '₹',
    themeMode: 'dark',
    contentPackIds: <String>['phase1_core', 'phase2_fno_oi'],
  );

  factory fromJson(
    Map<String, Object?> json,
    JsonRead read,
    AppSettings fallback,
  ) {
    return AppSettings(
      appName: read.string(
        json,
        'appName',
        fallback.appName,
        path: 'settings.',
      ),
      packageId: read.string(
        json,
        'packageId',
        fallback.packageId,
        path: 'settings.',
      ),
      locale: read.string(json, 'locale', fallback.locale, path: 'settings.'),
      currencySymbol: read.string(
        json,
        'currencySymbol',
        fallback.currencySymbol,
        path: 'settings.',
      ),
      themeMode: read.string(
        json,
        'themeMode',
        fallback.themeMode,
        path: 'settings.',
        allowed: const {'dark'},
      ),
      contentPackIds: read.stringList(
        json,
        'contentPackIds',
        fallback.contentPackIds,
        path: 'settings.',
      ),
    );
  }

  final String appName;
  final String packageId;
  final String locale;
  final String currencySymbol;
  final String themeMode;
  final List<String> contentPackIds;
}
