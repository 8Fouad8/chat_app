// utils/chat_date_formatter.dart
import 'package:intl/intl.dart';

class ChatDateFormatter {

  
  static String format(DateTime date) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      // Today → show time
      return DateFormat('h:mm a').format(date);
    }

    if (messageDate == yesterday) {
      // Yesterday
      return 'Yesterday';
    }

    if (now.difference(date).inDays < 7) {
      // This week → Mon, Tue, etc.
      return DateFormat('EEE').format(date);
    }

    // Older messages → full date
    return DateFormat('dd/MM/yyyy').format(date);
  }
}
