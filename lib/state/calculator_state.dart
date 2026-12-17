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

  String _displayValue = '0';
  bool _hasError = false;

  String get display => _hasError ? 'Ошибка' : _displayValue;
  String expression = '';

  double? _first;
  ArithmeticOperation? _op;
  bool _newNumber = false;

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
    if (_hasError) clear();

    if (_newNumber) {
      _displayValue = digit == '.' ? '0.' : digit;
      _newNumber = false;
      return;
    }

    if (digit == '.') {
      if (!_displayValue.contains('.')) _displayValue += '.';
      return;
    }

    _displayValue = _displayValue == '0' ? digit : _displayValue + digit;
  }

  void cosinus() => calculateTrig('cos', math.cos);

  void sinus() => calculateTrig('sin', math.sin);

  void calculateTrig(String name, double Function(double) calculate) {
    if (_hasError) return;

    final degrees = double.parse(_displayValue);
    final radians = degrees * math.pi / 180;
    final result = calculate(radians);

    expression = '$name($_displayValue°)';
    _displayValue = format(result);
    _newNumber = true;
  }

  void factorial() {
    if (_hasError) return;

    final number = double.parse(_displayValue);

    if (number < 0 || number != number.truncateToDouble()) {
      _hasError = true;
      expression = 'Факториал только для целых чисел >= 0';
      _newNumber = true;
      return;
    }

    var result = 1;
    for (var i = 1; i <= number.toInt(); i++) {
      result *= i;
    }

    expression = '$_displayValue!';
    _displayValue = format(result.toDouble());
    _newNumber = true;
  }

  void setOperation(ArithmeticOperation operation) {
    if (_hasError) return;

    if (_first != null && _op != null && !_newNumber) {
      final result = calculate(_first!, double.parse(_displayValue), _op!);

      if (result == null) {
        showError();
        return;
      }

      _displayValue = format(result);
    }

    _first = double.parse(_displayValue);
    _op = operation;
    expression = '$_displayValue ${operation.symbol}';
    _newNumber = true;
  }

  void equals() {
    if (_hasError) return;

    final operation = _op;
    if (_first == null || operation == null) return;

    final second = double.parse(_displayValue);
    final result = calculate(_first!, second, operation);

    if (result == null) {
      showError();
      return;
    }

    expression = '${format(_first!)} ${operation.symbol} ${format(second)} =';
    _displayValue = format(result);
    _first = null;
    _op = null;
    _newNumber = true;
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
    _hasError = true;
    expression = 'Деление на ноль';
    _first = null;
    _op = null;
    _newNumber = true;
  }

  void changeSign() {
    if (_displayValue == '0' || _hasError) return;

    _displayValue = _displayValue.startsWith('-')
        ? _displayValue.substring(1)
        : '-$_displayValue';
  }

  void backspace() {
    if (_newNumber) return;

    if (_displayValue.length <= 1 ||
        (_displayValue.length == 2 && _displayValue.startsWith('-'))) {
      _displayValue = '0';
    } else {
      _displayValue = _displayValue.substring(0, _displayValue.length - 1);
    }
  }

  void clear() {
    _hasError = false;
    _displayValue = '0';
    expression = '';
    _first = null;
    _op = null;
    _newNumber = false;
  }
}
