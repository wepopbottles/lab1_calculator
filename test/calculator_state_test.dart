import 'package:flutter_application_1/state/calculator_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final scenarios = [
    (
      name: 'adds two numbers',
      buttons: ['2', '+', '3', '='],
      display: '5',
      expression: '2 + 3 =',
    ),
    (
      name: 'subtracts and displays a negative result',
      buttons: ['3', '−', '5', '='],
      display: '-2',
      expression: '3 − 5 =',
    ),
    (
      name: 'multiplies two numbers',
      buttons: ['4', '×', '3', '='],
      display: '12',
      expression: '4 × 3 =',
    ),
    (
      name: 'divides and displays a fractional result',
      buttons: ['7', '÷', '2', '='],
      display: '3.5',
      expression: '7 ÷ 2 =',
    ),
    (
      name: 'shows an error when dividing by zero',
      buttons: ['7', '÷', '0', '='],
      display: 'Ошибка',
      expression: 'Деление на ноль',
    ),
    (
      name: 'divides zero by a nonzero number',
      buttons: ['0', '÷', '7', '='],
      display: '0',
      expression: '0 ÷ 7 =',
    ),
    (
      name: 'evaluates the pending operation before chaining the next one',
      buttons: ['2', '+', '3', '×', '4', '='],
      display: '20',
      expression: '5 × 4 =',
    ),
    (
      name: 'replaces the operator before the second operand is entered',
      buttons: ['2', '+', '×', '3', '='],
      display: '6',
      expression: '2 × 3 =',
    ),
  ];

  for (final scenario in scenarios) {
    test(scenario.name, () {
      final calculator = CalculatorState();

      for (final button in scenario.buttons) {
        calculator.press(button);
      }

      expect(calculator.display, scenario.display);
      expect(calculator.expression, scenario.expression);
    });
  }
}
