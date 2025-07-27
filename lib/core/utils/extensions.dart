import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String get formattedDate {
    return DateFormat('MMM yyyy').format(this);
  }

  String get formattedDateFull {
    return DateFormat('MMMM yyyy').format(this);
  }

  String get formattedDateWithDay {
    return DateFormat('MMM dd, yyyy').format(this);
  }

  bool get isCurrentMonth {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  bool get isCurrentYear {
    return year == DateTime.now().year;
  }
}

extension StringExtension on String {
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get titleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  String get initials {
    if (isEmpty) return '';
    final words = split(' ');
    if (words.length >= 2) {
      return '${words[0][0].toUpperCase()}${words[1][0].toUpperCase()}';
    }
    return this[0].toUpperCase();
  }

  bool get isValidEmail {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }

  bool get isValidPhone {
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
    return phoneRegex.hasMatch(this);
  }

  bool get isValidUrl {
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$'
    );
    return urlRegex.hasMatch(this);
  }
}

extension ListExtension<T> on List<T> {
  List<T> get reversedList {
    return List<T>.from(this).reversed.toList();
  }

  T? get firstOrNull {
    return isEmpty ? null : first;
  }

  T? get lastOrNull {
    return isEmpty ? null : last;
  }

  List<T> getDistinct() {
    return toSet().toList();
  }
}

extension NumExtension on num {
  String get formatCurrency {
    return NumberFormat.currency(symbol: '\$').format(this);
  }

  String get formatPercent {
    return '${(this * 100).toStringAsFixed(0)}%';
  }

  String get formatDecimal {
    return toStringAsFixed(2);
  }
} 