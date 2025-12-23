import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/logic/function_calculator.dart';

void main() {
  test('FunctionCalculator calculates y = x^3 - 15 correctly', () {
    final calculator = FunctionCalculator();

    expect(calculator.calculate(0), -15);
    expect(calculator.calculate(2), -7);
    expect(calculator.calculate(3), 12);
  });
}
