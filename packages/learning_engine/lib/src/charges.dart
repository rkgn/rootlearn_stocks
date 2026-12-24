/// One equity charge schedule. Rates are fractions of turnover unless noted.
class ChargeSchedule {
  const new({
    required this.id,
    required this.brokerageFlat,
    required this.brokeragePct,
    required this.brokerageCap,
    required this.sttBuy,
    required this.sttSell,
    required this.exchangeTxn,
    required this.sebi,
    required this.stampBuy,
    required this.gst,
    required this.dpSell,
  });

  factory fromJson(Map<String, Object?> json) {
    double n(String key) {
      final value = json[key];
      if (value is num) return value.toDouble();
      return 0;
    }

    return ChargeSchedule(
      id: json['id'] as String? ?? '',
      brokerageFlat: n('brokerageFlat'),
      brokeragePct: n('brokeragePct'),
      brokerageCap: n('brokerageCap'),
      sttBuy: n('sttBuy'),
      sttSell: n('sttSell'),
      exchangeTxn: n('exchangeTxn'),
      sebi: n('sebi'),
      stampBuy: n('stampBuy'),
      gst: n('gst'),
      dpSell: n('dpSell'),
    );
  }

  final String id;
  final double brokerageFlat;
  final double brokeragePct;
  final double brokerageCap;
  final double sttBuy;
  final double sttSell;
  final double exchangeTxn;
  final double sebi;
  final double stampBuy;
  final double gst;
  final double dpSell;

  double brokerage(double turnover) {
    final pct = turnover * brokeragePct;
    final raw = brokerageFlat > 0 ? brokerageFlat : pct;
    if (brokerageCap > 0 && raw > brokerageCap) return brokerageCap;
    return raw;
  }
}

class ChargeBreakdown {
  const new({
    required this.buyTurnover,
    required this.sellTurnover,
    required this.brokerage,
    required this.stt,
    required this.exchange,
    required this.sebi,
    required this.stamp,
    required this.gst,
    required this.dp,
  });

  final double buyTurnover;
  final double sellTurnover;
  final double brokerage;
  final double stt;
  final double exchange;
  final double sebi;
  final double stamp;
  final double gst;
  final double dp;

  double get total => brokerage + stt + exchange + sebi + stamp + gst + dp;
}

/// Computes Indian equity charges from a content schedule.
class ChargeCalculator {
  const new();

  ChargeBreakdown roundTrip({
    required ChargeSchedule schedule,
    required double buyPrice,
    required double sellPrice,
    required int quantity,
  }) {
    final buy = buyPrice * quantity;
    final sell = sellPrice * quantity;
    final brokerage = schedule.brokerage(buy) + schedule.brokerage(sell);
    final stt = buy * schedule.sttBuy + sell * schedule.sttSell;
    final exchange = (buy + sell) * schedule.exchangeTxn;
    final sebi = (buy + sell) * schedule.sebi;
    final stamp = buy * schedule.stampBuy;
    final gst = (brokerage + exchange + sebi) * schedule.gst;
    return ChargeBreakdown(
      buyTurnover: buy,
      sellTurnover: sell,
      brokerage: brokerage,
      stt: stt,
      exchange: exchange,
      sebi: sebi,
      stamp: stamp,
      gst: gst,
      dp: schedule.dpSell,
    );
  }

  /// Lowest sell price, to the paisa, that returns the buyer to zero after charges.
  double breakevenSellPrice({
    required ChargeSchedule schedule,
    required double buyPrice,
    required int quantity,
  }) {
    var low = buyPrice;
    var high = buyPrice * 1.2 + 5;
    for (var i = 0; i < 40; i++) {
      final mid = (low + high) / 2;
      final charges = roundTrip(
        schedule: schedule,
        buyPrice: buyPrice,
        sellPrice: mid,
        quantity: quantity,
      );
      final net = charges.sellTurnover - charges.buyTurnover - charges.total;
      if (net >= 0) {
        high = mid;
      } else {
        low = mid;
      }
    }
    return (high * 100).ceil() / 100;
  }

  bool withinTolerance({
    required double expected,
    required double picked,
    required double tolerancePct,
  }) {
    if (expected == 0) return picked.abs() <= tolerancePct;
    return ((picked - expected).abs() / expected.abs()) <= tolerancePct;
  }
}

class CorporateActionResult {
  const new({
    required this.shares,
    required this.price,
    required this.value,
    required this.cash,
  });

  final int shares;
  final double price;
  final double value;
  final double cash;
}

/// Applies a split, bonus or dividend to a holding. Value ignores later market moves.
CorporateActionResult applyCorporateAction({
  required int shares,
  required double price,
  required String kind,
  int from = 1,
  int to = 1,
  double dividendPerShare = 0,
}) {
  switch (kind) {
    case 'SPLIT':
      final nextShares = shares * to ~/ from;
      final nextPrice = price * from / to;
      return CorporateActionResult(
        shares: nextShares,
        price: nextPrice,
        value: nextShares * nextPrice,
        cash: 0,
      );
    case 'BONUS':
      final nextShares = shares + (shares * to ~/ from);
      final nextPrice = price * shares / nextShares;
      return CorporateActionResult(
        shares: nextShares,
        price: nextPrice,
        value: nextShares * nextPrice,
        cash: 0,
      );
    case 'DIVIDEND':
      final nextPrice = price - dividendPerShare;
      return CorporateActionResult(
        shares: shares,
        price: nextPrice,
        value: shares * nextPrice,
        cash: shares * dividendPerShare,
      );
    default:
      return CorporateActionResult(
        shares: shares,
        price: price,
        value: shares * price,
        cash: 0,
      );
  }
}
