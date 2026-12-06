import 'package:flutter_test/flutter_test.dart';
import 'package:medicine_reminder/core/methods/get_current_day_index.dart';

void main() {
  test('getCurrentDayIndex returns a valid week day index', () {
    expect(getCurrentDayIndex(), inInclusiveRange(0, 6));
  });
}
