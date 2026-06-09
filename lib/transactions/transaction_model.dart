/// Model representing a single transaction.
class TransactionModel {
  final String id;
  final String userId;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final String status;
  final String type; // 'credit' or 'debit'

  TransactionModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.status,
    required this.type,
  });
}
