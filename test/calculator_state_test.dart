import 'package:flutter_application_1/state/calculator_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final scenarios = [
    (
      name: 'adds two numbers',
      buttons: [
        CalculatorKey.two,
        CalculatorKey.add,
        CalculatorKey.three,
        CalculatorKey.equals,
      ],
      display: '5',
      expression: '2 + 3 =',
    ),
    (
      name: 'subtracts and displays a negative result',
      buttons: [
        CalculatorKey.three,
        CalculatorKey.subtract,
        CalculatorKey.five,
        CalculatorKey.equals,
      ],
      display: '-2',
      expression: '3 − 5 =',
    ),
    (
      name: 'multiplies two numbers',
      buttons: [
        CalculatorKey.four,
        CalculatorKey.multiply,
        CalculatorKey.three,
        CalculatorKey.equals,
      ],
      display: '12',
      expression: '4 × 3 =',
    ),
    (
      name: 'divides and displays a fractional result',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.two,
        CalculatorKey.equals,
      ],
      display: '3.5',
      expression: '7 ÷ 2 =',
    ),
    (
      name: 'shows an error when dividing by zero',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.zero,
        CalculatorKey.equals,
      ],
      display: 'Ошибка',
      expression: 'Деление на ноль',
    ),
    (
      name: 'divides zero by a nonzero number',
      buttons: [
        CalculatorKey.zero,
        CalculatorKey.divide,
        CalculatorKey.seven,
        CalculatorKey.equals,
      ],
      display: '0',
      expression: '0 ÷ 7 =',
    ),
    (
      name: 'evaluates the pending operation before chaining the next one',
      buttons: [
        CalculatorKey.two,
        CalculatorKey.add,
        CalculatorKey.three,
        CalculatorKey.multiply,
        CalculatorKey.four,
        CalculatorKey.equals,
      ],
      display: '20',
      expression: '5 × 4 =',
    ),
    (
      name: 'replaces the operator before the second operand is entered',
      buttons: [
        CalculatorKey.two,
        CalculatorKey.add,
        CalculatorKey.multiply,
        CalculatorKey.three,
        CalculatorKey.equals,
      ],
      display: '6',
      expression: '2 × 3 =',
    ),
    (
      name: 'shows an error for a fractional factorial',
      buttons: [
        CalculatorKey.one,
        CalculatorKey.decimal,
        CalculatorKey.five,
        CalculatorKey.factorial,
      ],
      display: 'Ошибка',
      expression: 'Факториал только для целых чисел >= 0',
    ),
    (
      name: 'shows an error for a negative factorial',
      buttons: [
        CalculatorKey.three,
        CalculatorKey.changeSign,
        CalculatorKey.factorial,
      ],
      display: 'Ошибка',
      expression: 'Факториал только для целых чисел >= 0',
    ),
    (
      name: 'ignores operators and editing keys while showing a division error',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.zero,
        CalculatorKey.equals,
        CalculatorKey.add,
        CalculatorKey.equals,
        CalculatorKey.sine,
        CalculatorKey.cosine,
        CalculatorKey.factorial,
        CalculatorKey.changeSign,
        CalculatorKey.backspace,
      ],
      display: 'Ошибка',
      expression: 'Деление на ноль',
    ),
    (
      name: 'starts a new number after division by zero',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.zero,
        CalculatorKey.equals,
        CalculatorKey.four,
        CalculatorKey.add,
        CalculatorKey.two,
        CalculatorKey.equals,
      ],
      display: '6',
      expression: '4 + 2 =',
    ),
    (
      name: 'starts a decimal after an invalid factorial',
      buttons: [
        CalculatorKey.three,
        CalculatorKey.changeSign,
        CalculatorKey.factorial,
        CalculatorKey.decimal,
      ],
      display: '0.',
      expression: '',
    ),
    (
      name: 'clear resets the display and expression after an error',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.zero,
        CalculatorKey.equals,
        CalculatorKey.clear,
      ],
      display: '0',
      expression: '',
    ),
    (
      name: 'shows the division error when chaining operators',
      buttons: [
        CalculatorKey.seven,
        CalculatorKey.divide,
        CalculatorKey.zero,
        CalculatorKey.add,
      ],
      display: 'Ошибка',
      expression: 'Деление на ноль',
    ),
    (
      name: 'equals keeps a factorial error with an operation pending',
      buttons: [
        CalculatorKey.two,
        CalculatorKey.add,
        CalculatorKey.three,
        CalculatorKey.changeSign,
        CalculatorKey.factorial,
        CalculatorKey.equals,
      ],
      display: 'Ошибка',
      expression: 'Факториал только для целых чисел >= 0',
    ),
    (
      name: 'ignores a second decimal point and supports backspace',
      buttons: [
        CalculatorKey.one,
        CalculatorKey.decimal,
        CalculatorKey.two,
        CalculatorKey.decimal,
        CalculatorKey.three,
        CalculatorKey.backspace,
      ],
      display: '1.2',
      expression: '',
    ),
    (
      name: 'calculates cosine in degrees',
      buttons: [CalculatorKey.six, CalculatorKey.zero, CalculatorKey.cosine],
      display: '0.5',
      expression: 'cos(60°)',
    ),
    (
      name: 'calculates sine in degrees',
      buttons: [CalculatorKey.three, CalculatorKey.zero, CalculatorKey.sine],
      display: '0.5',
      expression: 'sin(30°)',
    ),
    (
      name: 'calculates 21 factorial without integer overflow',
      buttons: [CalculatorKey.two, CalculatorKey.one, CalculatorKey.factorial],
      display: '51090942171709440000',
      expression: '21!',
    ),
    (
      name: 'rejects factorials outside the range of subsequent calculations',
      buttons: [
        CalculatorKey.one,
        CalculatorKey.seven,
        CalculatorKey.one,
        CalculatorKey.factorial,
      ],
      display: 'Ошибка',
      expression: 'Факториал поддерживается до 170',
    ),
    (
      name: 'calculates a valid factorial',
      buttons: [CalculatorKey.five, CalculatorKey.factorial],
      display: '120',
      expression: '5!',
    ),
    (
      name: 'chaining uses the rounded intermediate result',
      buttons: [
        CalculatorKey.one,
        CalculatorKey.divide,
        CalculatorKey.three,
        CalculatorKey.multiply,
        CalculatorKey.three,
        CalculatorKey.equals,
      ],
      display: '0.9999999999',
      expression: '0.3333333333 × 3 =',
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
