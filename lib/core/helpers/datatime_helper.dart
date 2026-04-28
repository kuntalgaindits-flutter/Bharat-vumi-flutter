import 'package:intl/intl.dart';

/// 1. Convert DateTime -> "DD MMM YYYY" (e.g., "27 Sep 2025")
String formatDate(DateTime? date) {
  if (date == null) return "INVALID DATE";
  final DateFormat formatter = DateFormat('dd MMM yyyy');
  return formatter.format(date);
}

String formatDateToYYYYMMDD(DateTime? date) {
  if (date == null) return "INVALID DATE";
  final DateFormat formatter = DateFormat('yyyy-MM-dd');
  return formatter.format(date);
}

/// 4. Convert DateTime -> "HH:MM" (e.g., "12 : 30 ")
String formatTime(DateTime? time) {
  if (time == null) return "INVALID TIME";
  final DateFormat formatter = DateFormat('HH:mm');
  return formatter.format(time);
}

/// 2. Convert DateTime -> "DD MMM YYYY HH:MM" (e.g., "27 Sep 2025 14:35")
String formatDateTime(DateTime? dateTime) {
  if (dateTime == null) return "INVALID DATE";
  final DateFormat formatter = DateFormat('dd MMM yyyy HH:mm');
  return formatter.format(dateTime);
}

/// 3. Converts DateTime -> "DD MMM YYYY hh:mm a" (e.g., "27 Sep 2025 02:35 PM")
String formatDateTime12H(DateTime? dateTime, {bool isSeperatorNeeded = false}) {
  if (dateTime == null) return "INVALID DATE";
  final DateFormat formatter = DateFormat(
      isSeperatorNeeded ? 'dd MMM yyyy - hh:mm a' : 'dd MMM yyyy hh:mm a');
  return formatter.format(dateTime);
}

bool isSameDate(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

String datetime12(String time24) {
  // time24 should be like "14:30" or "09:05"
  final parts = time24.split(":");

  if (parts.length != 2) return time24; // invalid input -> return as is

  int hour = int.tryParse(parts[0]) ?? 0;
  int minute = int.tryParse(parts[1]) ?? 0;

  final suffix = hour >= 12 ? "PM" : "AM";

  // Convert 0 -> 12, 13..23 -> 1..11
  final hour12 = hour % 12 == 0 ? 12 : hour % 12;

  final m = minute.toString().padLeft(2, '0');

  return "$hour12:$m $suffix";
}