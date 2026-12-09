import 'package:intl/intl.dart';

extension CurrencyExtention on double {
  String get currency =>
      NumberFormat.currency(locale: 'id', symbol: 'Rp ').format(this);
}
