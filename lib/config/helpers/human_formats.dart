import 'package:intl/intl.dart';

class HumanFormats {
  static String number(double number) {
    double corrected = number * 1000;
    final formattedNumber = NumberFormat.compactCurrency(
      decimalDigits: 0,
      symbol: '',
      locale: 'en',
    ).format(corrected);

    return formattedNumber;
  }
}
