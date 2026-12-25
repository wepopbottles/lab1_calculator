import 'dart:math' as math;

enum ArithmeticOperation {
  add('+'),
  subtract('−'),
  multiply('×'),
  divide('÷');

  const ArithmeticOperation(this.symbol);

  final String symbol;
}

double? calculateArithmetic(double a, double b, ArithmeticOperation operation) {
  return switch (operation) {
    ArithmeticOperation.add => a + b,
    ArithmeticOperation.subtract => a - b,
    ArithmeticOperation.multiply => a * b,
    ArithmeticOperation.divide => b == 0 ? null : a / b,
  };
}

double calculateInDegrees(double degrees, double Function(double) calculate) {
  return calculate(degrees * math.pi / 180);
}

// 170! is the largest factorial that fits in the double range used by other keys.
const _maxFactorialInput = 170;

({BigInt? value, String? error}) calculateFactorial(double number) {
  if (number < 0 || number != number.truncateToDouble()) {
    return (value: null, error: 'Факториал только для целых чисел >= 0');
  }
  if (number > _maxFactorialInput) {
    return (
      value: null,
      error: 'Факториал поддерживается до $_maxFactorialInput',
    );
  }

  final limit = number.toInt();
  var result = BigInt.one;
  for (var i = 2; i <= limit; i++) {
    result *= BigInt.from(i);
  }
  return (value: result, error: null);
}
