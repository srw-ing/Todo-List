import 'package:intl/intl.dart';

class DatetimeModel {
  String formatDateTime(DateTime datetime) {
    String formatTime = DateFormat('hh:mm a').format(datetime.toLocal());
    String formatDate = DateFormat('MM/dd/yy').format(datetime.toLocal());
    return '$formatTime -$formatDate';
  }
}
