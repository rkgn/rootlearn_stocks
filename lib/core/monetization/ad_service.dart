import 'package:rootlearn_stocks/core/monetization/ad_placement.dart';

abstract class AdService {
  Future<void> initialize();
  Future<bool> isReady(AdPlacement placement);
  Future<AdResult> show(AdPlacement placement);
  Future<void> dispose();
}
