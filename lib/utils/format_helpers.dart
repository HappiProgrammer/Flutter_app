// Helper functions to replace the intl package for currency and date formatting.

/// Formats a double as a dollar currency string with commas.
/// Example: 12450.0 -> "$12,450.00"
String formatCurrency(double amount) {
  final parts = amount.toStringAsFixed(2).split('.');
  final intPart = parts[0];
  final decPart = parts[1];
  final buffer = StringBuffer();
  for (int i = 0; i < intPart.length; i++) {
    if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(',');
    buffer.write(intPart[i]);
  }
  return '\$$buffer.$decPart';
}

/// Formats a DateTime as a readable string.
/// Example: DateTime(2025, 1, 5, 14, 30) -> "Jan 05, 2025 - 14:30"
String formatDate(DateTime dt) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final month = months[dt.month - 1];
  final day = dt.day.toString().padLeft(2, '0');
  final hour = dt.hour.toString().padLeft(2, '0');
  final min = dt.minute.toString().padLeft(2, '0');
  return '$month $day, ${dt.year} - $hour:$min';
}
