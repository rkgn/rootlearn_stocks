import 'package:flutter_test/flutter_test.dart';
import 'package:rootlearn_stocks/core/utils/plural.dart';

void main() {
  test('count labels use the singular for one', () {
    expect(countLabel(1, 'chapter', 'chapters'), '1 chapter');
    expect(countLabel(0, 'chapter', 'chapters'), '0 chapters');
    expect(countLabel(2, 'chapter', 'chapters'), '2 chapters');
    expect(countLabel(1, 'lesson', 'lessons'), '1 lesson');
    expect(countLabel(1, 'drill', 'drills'), '1 drill');
  });
}
