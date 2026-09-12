import 'package:intl/intl.dart';

class Formatters {
  static String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'TBA';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM d, yyyy').format(date);
    } catch (_) {
      return dateStr;
    }
  }

  static String formatReleaseMonthDay(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'Coming Soon';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM d').format(date);
    } catch (_) {
      return 'Coming Soon';
    }
  }

  static String formatYear(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateStr);
      return date.year.toString();
    } catch (_) {
      return dateStr;
    }
  }

  static String formatRuntime(int? minutes) {
    if (minutes == null || minutes <= 0) return 'N/A';
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (hours > 0 && remainingMinutes > 0) {
      return '${hours}h ${remainingMinutes}m';
    } else if (hours > 0) {
      return '${hours}h';
    } else {
      return '${remainingMinutes}m';
    }
  }

  static String formatRating(double? rating) {
    if (rating == null || rating <= 0) return 'NR';
    return rating.toStringAsFixed(1);
  }

  static String formatVoteCount(int? count) {
    if (count == null || count <= 0) return '0';
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }
}
