/// Consent hooks for a future non-AdMob advertising provider.
abstract class ConsentService {
  Future<void> initialize();
  Future<bool> adsAllowed();
}

class NoOpConsentService implements ConsentService {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> adsAllowed() async => false;
}
