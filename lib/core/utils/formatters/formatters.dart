import 'package:intl/intl.dart';

class Formatters {
  // 03/10/2025 at 11:20 PM (12-hour format)
  // 03/10/2025 at 23:20 (24-hour format).
  static String formatDateAndTime(
    DateTime? date, {
    bool use24hrFormat = false,
  }) {
    date ??= DateTime.now();
    final onlyDate = DateFormat('dd/MM/yyyy').format(date);
    final timeFormat = use24hrFormat ? 'HH:mm' : 'hh:mm a';
    final onlyTime = DateFormat(timeFormat).format(date);
    return '$onlyDate at $onlyTime';
  }

  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MM-yyyy').format(date);
  }
}
