import 'package:intl/intl.dart';

class DateFormatter {
  //to YYYY-MM-DD
  static String formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  //to DD/MM/YYYY
  static String formatStringDateTimeVN(String dateString) {
    final inputFormat = DateFormat('yyyy-MM-dd');
    final outputFormat = DateFormat('dd-MM-yyyy');

    final date = inputFormat.parse(dateString);
    return outputFormat.format(date);
  }

  //10:30:00 to 10:30
  static String formatTime(String time) {
    return time.substring(0, 5);
  }

  //to DD-MM-YYYY
  static String formatDateTimeVN(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}';
  }
}
