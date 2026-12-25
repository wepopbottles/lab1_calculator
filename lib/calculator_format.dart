const _resultDecimalPlaces = 10;

String formatResult(double number) {
  final rounded = double.parse(number.toStringAsFixed(_resultDecimalPlaces));

  if (rounded == rounded.truncateToDouble()) {
    return rounded.toInt().toString();
  }

  return rounded.toString();
}
