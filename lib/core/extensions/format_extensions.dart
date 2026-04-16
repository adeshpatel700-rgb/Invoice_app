import 'package:intl/intl.dart';

import '../constants/app_constants.dart';

extension CurrencyFormatExtension on num {
  String toCurrency(String currency) {
    final NumberFormat formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: currency == 'INR' ? '₹' : '$currency ',
      decimalDigits: 2,
    );
    return formatter.format(this);
  }
}

extension DateFormatExtension on DateTime {
  String toAppDate() {
    return DateFormat(AppConstants.datePattern).format(this);
  }

  String toMonthLabel() {
    return DateFormat(AppConstants.monthPattern).format(this);
  }
}
