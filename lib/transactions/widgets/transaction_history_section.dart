import 'package:flutter/material.dart';
import '../../utils/format_helpers.dart';
import '../transaction_model.dart';

/// Shows the last 5 transactions on the home screen with a "See All" button.
class TransactionHistorySection extends StatelessWidget {
  final List<TransactionModel> transactions;
  final VoidCallback onSeeAll;

  const TransactionHistorySection({
    super.key,
    required this.transactions,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Transaction History',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: onSeeAll,
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Show at most 5 recent transactions
          Column(
            children: transactions
                .take(5)
                .map((t) => TransactionRow(transaction: t))
                .toList(),
          ),
        ],
      ),
    );
  }
}

/// A single row displaying one transaction's icon, title, category, and amount.
class TransactionRow extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionRow({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isDebit = transaction.type == 'debit';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isDebit
                  ? Icons.shopping_bag_outlined
                  : Icons.account_balance_wallet_outlined,
              color: const Color(0xFF1E3ABA),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  transaction.category,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '${isDebit ? '-' : '+'}${formatCurrency(transaction.amount)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isDebit ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}
