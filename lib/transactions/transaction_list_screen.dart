import 'package:flutter/material.dart';
import '../app_state.dart';
import 'widgets/transaction_history_section.dart';
import 'transaction_model.dart';

/// Full transaction list screen with filter chips (All / Expenses / Income).
class TransactionListScreen extends StatefulWidget {
  final AppState appState;

  const TransactionListScreen({super.key, required this.appState});

  @override
  State<TransactionListScreen> createState() => _TransactionListScreenState();
}

class _TransactionListScreenState extends State<TransactionListScreen> {
  String _filterType = 'all';

  @override
  Widget build(BuildContext context) {
    // Get the current list of transactions from app state
    final List<TransactionModel> allTransactions = widget.appState.transactions;

    // Apply filter: all, debit only, or credit only
    final filtered = _filterType == 'all'
        ? allTransactions
        : allTransactions.where((t) => t.type == _filterType).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text('No transactions found'))
                : ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) =>
                        TransactionRow(transaction: filtered[index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          _filterChip('all', 'All'),
          _filterChip('debit', 'Expenses'),
          _filterChip('credit', 'Income'),
        ],
      ),
    );
  }

  Widget _filterChip(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: _filterType == value,
        onSelected: (selected) {
          if (selected) setState(() => _filterType = value);
        },
      ),
    );
  }
}
