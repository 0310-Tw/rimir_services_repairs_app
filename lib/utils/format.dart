class AppFormatters {
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static String money(double amount) {
    return 'JMD \$${amount.toStringAsFixed(2)}';
  }

  static String date(DateTime value) {
    final dayName = _weekdays[value.weekday - 1];
    final monthName = _months[value.month - 1];
    return '$dayName, ${value.day} $monthName ${value.year}';
  }

  static String time(DateTime value) {
    final int hour = value.hour == 0
        ? 12
        : value.hour > 12
            ? value.hour - 12
            : value.hour;
    final String minute = value.minute.toString().padLeft(2, '0');
    final String suffix = value.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $suffix';
  }

  static String duration(int minutes) {
    final int hours = minutes ~/ 60;
    final int remainingMinutes = minutes % 60;

    if (hours == 0) {
      return '$minutes mins';
    }

    if (remainingMinutes == 0) {
      return '$hours hr${hours == 1 ? '' : 's'}';
    }

    return '$hours hr${hours == 1 ? '' : 's'} $remainingMinutes mins';
  }
}
