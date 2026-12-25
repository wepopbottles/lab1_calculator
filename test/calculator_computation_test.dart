import 'package:flutter_application_1/state/calculator_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('format removes the decimal part of an exact integer', () {
    expect(CalculatorState().format(-12.0), '-12');
  });

  test('format rounds a negative fraction to ten decimal places', () {
    expect(CalculatorState().format(-0.12345678906), '-0.1234567891');
  });

  test('format rounds a fraction near an integer to the integer', () {
    expect(CalculatorState().format(1.99999999999), '2');
  });

  test('a negative-zero divisor is rejected', () {
    expect(
      CalculatorState().calculate(7, -0.0, ArithmeticOperation.divide),
      isNull,
    );
  });

  test('cosine of 180 degrees shows a negative integer', () {
    final state = CalculatorState();
    for (final digit in '180'.split('')) {
      state.addDigit(digit);
    }

    state.press(CalculatorKey.cosine);

    expect(state.display, '-1');
    expect(state.expression, 'cos(180°)');
  });

  test('sine of 270 degrees starts a fresh number on the next digit', () {
    final state = CalculatorState();
    for (final digit in '270'.split('')) {
      state.addDigit(digit);
    }

    state.press(CalculatorKey.sine);
    expect(state.display, '-1');
    expect(state.expression, 'sin(270°)');
    state.press(CalculatorKey.two);
    expect(state.display, '2');
  });

  test('factorial of zero is one', () {
    final state = CalculatorState()..press(CalculatorKey.factorial);

    expect(state.display, '1');
    expect(state.expression, '0!');
  });

  test('factorial accepts 170 and displays the full integer', () {
    final state = CalculatorState();
    for (final digit in '170'.split('')) {
      state.addDigit(digit);
    }

    state.press(CalculatorKey.factorial);

    expect(state.expression, '170!');
    expect(
      state.display,
      '72574156153079989673967282111292631147169916812964513765435777'
      '98900561843401706157852350749242617459511490991237838520776666'
      '02256544275302532890077320751090240043028005829560396661259965'
      '82571043985582942575689663134396122625710949468067112055688804'
      '57193340212661452800000000000000000000000000000000000000000',
    );
  });
}
