import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

void hideKeyboard() {
  FocusManager.instance.primaryFocus?.unfocus();
}

String formatToReadableNumber(num value) {
  if (value >= 1e9) {
    return '${(value / 1e9).toStringAsFixed(2)}B'; // Billion
  } else if (value >= 1e6) {
    return '${(value / 1e6).toStringAsFixed(2)}M'; // Million
  } else if (value >= 1e3) {
    return '${(value / 1e3).toStringAsFixed(2)}K'; // Thousand
  } else {
    return value.toString(); // Less than 1k, no formatting
  }
}

class TwoDigitAfterDecimalValueFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final regEx = RegExp(r'^\d*\.?\d{0,2}$');

    // Allow only if new input fully matches pattern
    if (regEx.hasMatch(newValue.text)) {
      return newValue;
    }

    // Otherwise, reject change and keep old value
    return oldValue;
  }
}

String formatNumber(num number) {
  final formatter = NumberFormat('#,##0.00', 'en_US');
  return formatter.format(number);
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

void copyToClipboard(BuildContext context, String textToCopy) {
  Clipboard.setData(ClipboardData(text: textToCopy));
  ScaffoldMessenger.of(context)
      .showSnackBar(const SnackBar(content: Text('Copied to clipboard!')));
}

String formatIsoDate(String isoDate) {
  DateTime dateTime = DateTime.parse(isoDate);
  return DateFormat('MMM d yyyy, hh:mm a').format(dateTime.toLocal());
}

String formatTime(DateTime dateTime) {
  return DateFormat('hh:mm a').format(dateTime.toLocal());
}

String convertTo24Hour(String time12) {
  final dateTime = DateFormat('hh:mm a').parse(time12);
  return DateFormat('HH:mm').format(dateTime);
}

String convertTo12Hour(String time24) {
  final dateTime = DateFormat('HH:mm:ss').parse(time24);
  return DateFormat('hh:mm a').format(dateTime);
}

String formatDate(DateTime dateTime) {
  return DateFormat('dd MMM yyyy').format(dateTime.toLocal());
}

String getCurrentDate() {
  DateTime dateTime = DateTime.now();
  return DateFormat('MMMM yyyy').format(dateTime.toLocal());
}

String convertToYMD(String dateStr) {
  // Try parsing with weekday
  DateTime dateTime = DateFormat("dd MMM yyyy").parse(dateStr);
  return DateFormat("yyyy-MM-dd").format(dateTime);
}

String convertToDMY(String dateStr) {
  // Try parsing with weekday
  DateTime dateTime = DateFormat("yyyy-MM-dd").parse(dateStr);
  return DateFormat("dd MMM yyyy").format(dateTime);
}

DateTime convertStringToDate(String dateStr) {
  return DateFormat("yyyy-MM-dd").parse(dateStr);
}
// Try parsing with weekday

String getDayLabel(DateTime date) {
  final now = DateTime.now();
  final today = DateTime.utc(now.year, now.month, now.day);
  final input = DateTime.utc(date.year, date.month, date.day);

  final difference = today.difference(input).inDays;

  if (difference == 0) {
    return 'Today';
  } else if (difference == 1) {
    return 'Yesterday';
  } else if (difference < 0 || difference >= 7) {
    return formatDate(date);
  } else {
    const dayNames = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return dayNames[date.weekday - 1];
  }
}

Color hexToColor(String hexString) {
  hexString = hexString.toUpperCase().replaceAll("#", "");
  if (hexString.length == 6) {
    hexString = "FF$hexString"; // Add full opacity if alpha is missing
  }
  return Color(int.parse(hexString, radix: 16));
}

String colorToHex(Color color) {
  final rgb = color.toARGB32() & 0xFFFFFF;
  return '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

final Set<String> _busyKeys = {};

/// Runs [action] and ignores further taps with the same [key] for a moment.
Future<void> debounceTap(
  VoidCallback? action, {
  String key = 'click',
  int delayMilliseconds = 300,
}) async {
  if (!_busyKeys.add(key)) return;
  try {
    action?.call();
    await Future<void>.delayed(Duration(milliseconds: delayMilliseconds));
  } finally {
    _busyKeys.remove(key);
  }
}
