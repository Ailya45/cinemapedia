import 'package:intl/intl.dart';

class HumansFormat {
  static String number(double number, [int decimalDigits = 0]) {
    final formatterNumber = NumberFormat.compactCurrency(
      decimalDigits: decimalDigits,
      symbol: '',
      locale: 'en_US',
    ).format(number);

    return formatterNumber;
  }
}
