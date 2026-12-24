import 'package:rootlearn_stocks/core/monetization/ad_placement.dart';
import 'package:rootlearn_stocks/core/monetization/ad_service.dart';

class NoOpAdService implements AdService {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> isReady(AdPlacement placement) async => false;

  @override
  Future<AdResult> show(AdPlacement placement) async => AdResult.disabled;

  @override
  Future<void> dispose() async {}
}
