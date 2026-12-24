import 'package:learning_engine/learning_engine.dart';
import 'package:test/test.dart';

void main() {
  const schedule = ChargeSchedule(
    id: 'equity_delivery_discount_broker_v1',
    brokerageFlat: 0,
    brokeragePct: 0,
    brokerageCap: 0,
    sttBuy: 0.001,
    sttSell: 0.001,
    exchangeTxn: 0.0000297,
    sebi: 0.000001,
    stampBuy: 0.00015,
    gst: 0.18,
    dpSell: 15.93,
  );

  test('delivery breakeven sits above the buy price', () {
    const calc = ChargeCalculator();
    final price = calc.breakevenSellPrice(
      schedule: schedule,
      buyPrice: 420,
      quantity: 100,
    );
    expect(price, greaterThan(420));
    final flat = calc.roundTrip(
      schedule: schedule,
      buyPrice: 420,
      sellPrice: 420,
      quantity: 100,
    );
    expect(flat.total, greaterThan(0));
    final recovered = calc.roundTrip(
      schedule: schedule,
      buyPrice: 420,
      sellPrice: price,
      quantity: 100,
    );
    expect(
      recovered.sellTurnover - recovered.buyTurnover - recovered.total,
      greaterThanOrEqualTo(-0.02),
    );
  });

  test('a 1:5 split keeps holding value unchanged', () {
    final result = applyCorporateAction(
      shares: 50,
      price: 800,
      kind: 'SPLIT',
      to: 5,
    );
    expect(result.shares, 250);
    expect(result.price, 160);
    expect(result.value, 40000);
  });
}
