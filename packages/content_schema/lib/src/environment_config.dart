class EnvironmentConfig {
  const new({
    required this.name,
    required this.logLevel,
    required this.debugGallery,
    required this.firebaseEnabled,
  });

  factory defaults() => const EnvironmentConfig(
    name: 'dev',
    logLevel: 'debug',
    debugGallery: true,
    firebaseEnabled: false,
  );

  factory fromDefines({
    required String name,
    required String logLevel,
    required bool debugGallery,
    required bool firebaseEnabled,
  }) {
    return EnvironmentConfig(
      name: name,
      logLevel: logLevel,
      debugGallery: debugGallery,
      firebaseEnabled: firebaseEnabled,
    );
  }

  final String name;
  final String logLevel;
  final bool debugGallery;
  final bool firebaseEnabled;
}
