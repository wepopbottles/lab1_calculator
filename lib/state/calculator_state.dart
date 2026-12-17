import 'dart:math' as math;

class CalculatorState {
  String display = '0';
  String expression = '';

  double? first;
  String? op;
  bool newNumber = false;

  void press(String button) {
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
      case '+':
      case '−':
      case '×':
      case '÷':
        setOperation(button);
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

  void setOperation(String operation) {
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
    expression = '$display $operation';
    newNumber = true;
  }

  void equals() {
    if (first == null || op == null) return;

    final second = double.parse(display);
    final result = calculate(first!, second, op!);

    if (result == null) {
      showError();
      return;
    }

    expression = '${format(first!)} $op ${format(second)} =';
    display = format(result);
    first = null;
    op = null;
    newNumber = true;
  }

  double? calculate(double a, double b, String operation) {
    switch (operation) {
      case '+':
        return a + b;
      case '−':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b == 0 ? null : a / b;
      default:
        return null;
    }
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

    display = display.startsWith('-')
        ? display.substring(1)
        : '-$display';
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
