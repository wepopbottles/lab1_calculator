import 'dart:math' as math;

enum ArithmeticOperation {
  add('+'),
  subtract('−'),
  multiply('×'),
  divide('÷');

  const ArithmeticOperation(this.symbol);

  final String symbol;
}

class CalculatorState {
  static final _operationsBySymbol = {
    for (final operation in ArithmeticOperation.values)
      operation.symbol: operation,
  };

  String display = '0';
  String expression = '';

  double? first;
  ArithmeticOperation? op;
  bool newNumber = false;

  void press(String button) {
    final operation = _operationsBySymbol[button];
    if (operation != null) {
      setOperation(operation);
      return;
    }

    switch (button) {
      case 'C':
        clear();
        break;
      case '⌫':
        backspace();
        break;
      case '+/-':
        changeSign();
        break;
      case '=':
        equals();
        break;
      case 'cos':
        cosinus();
        break;
      case 'sin':
        sinus();
        break;
      case '!':
        factorial();
        break;
      default:
        addDigit(button);
        break;
    }
  }

  void addDigit(String digit) {
    if (display == 'Ошибка') clear();

    if (newNumber) {
      display = digit == '.' ? '0.' : digit;
      newNumber = false;
      return;
    }

    if (digit == '.') {
      if (!display.contains('.')) display += '.';
      return;
    }

    display = display == '0' ? digit : display + digit;
  }

  void cosinus() => calculateTrig('cos', math.cos);

  void sinus() => calculateTrig('sin', math.sin);

  void calculateTrig(String name, double Function(double) calculate) {
    if (display == 'Ошибка') return;

    final degrees = double.parse(display);
    final radians = degrees * math.pi / 180;
    final result = calculate(radians);

    expression = '$name($display°)';
    display = format(result);
    newNumber = true;
  }

  void factorial() {
    if (display == 'Ошибка') return;

    final number = double.parse(display);

    if (number < 0 || number != number.truncateToDouble()) {
      display = 'Ошибка';
      expression = 'Факториал только для целых чисел >= 0';
      newNumber = true;
      return;
    }

    var result = 1;
    for (var i = 1; i <= number.toInt(); i++) {
      result *= i;
    }

    expression = '$display!';
    display = format(result.toDouble());
    newNumber = true;
  }

  void setOperation(ArithmeticOperation operation) {
    if (display == 'Ошибка') return;

    if (first != null && op != null && !newNumber) {
      final result = calculate(first!, double.parse(display), op!);

      if (result == null) {
        showError();
        return;
      }

      display = format(result);
    }

    first = double.parse(display);
    op = operation;
    expression = '$display ${operation.symbol}';
    newNumber = true;
  }

  void equals() {
    final operation = op;
    if (first == null || operation == null) return;

    final second = double.parse(display);
    final result = calculate(first!, second, operation);

    if (result == null) {
      showError();
      return;
    }

    expression = '${format(first!)} ${operation.symbol} ${format(second)} =';
    display = format(result);
    first = null;
    op = null;
    newNumber = true;
  }

  double? calculate(double a, double b, ArithmeticOperation operation) {
    return switch (operation) {
      ArithmeticOperation.add => a + b,
      ArithmeticOperation.subtract => a - b,
      ArithmeticOperation.multiply => a * b,
      ArithmeticOperation.divide => b == 0 ? null : a / b,
    };
  }

  String format(double number) {
    final rounded = double.parse(number.toStringAsFixed(10));

    if (rounded == rounded.truncateToDouble()) {
      return rounded.toInt().toString();
    }

    return rounded.toString();
  }

  void showError() {
    display = 'Ошибка';
    expression = 'Деление на ноль';
    first = null;
    op = null;
    newNumber = true;
  }

  void changeSign() {
    if (display == '0' || display == 'Ошибка') return;

    display = display.startsWith('-') ? display.substring(1) : '-$display';
  }

  void backspace() {
    if (newNumber) return;

    if (display.length <= 1 ||
        (display.length == 2 && display.startsWith('-'))) {
      display = '0';
    } else {
      display = display.substring(0, display.length - 1);
    }
  }

  void clear() {
    display = '0';
    expression = '';
    first = null;
    op = null;
    newNumber = false;
  }
}
