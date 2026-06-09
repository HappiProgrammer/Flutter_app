import 'package:flutter/material.dart';
import '../app_state.dart';
import 'widgets/header_section.dart';
import 'widgets/bank_card_widget.dart';
import 'widgets/action_grid_section.dart';
import '../transactions/widgets/transaction_history_section.dart';
import '../transactions/transaction_list_screen.dart';
import '../screens/transfer_screen.dart';
import '../screens/cards_screen.dart';

/// Main dashboard screen showing balance, actions, and recent transactions.
class MyHomePage extends StatefulWidget {
  final AppState appState;
  final VoidCallback onLogout;

  const MyHomePage({
    super.key,
    required this.appState,
    required this.onLogout,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  static const Color primaryBlue = Color(0xFF1E3ABA);

  void _onItemTapped(int index) {
    if (index == 1) {
      // Navigate to Cards management screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CardsScreen(appState: widget.appState),
        ),
      );
    } else if (index == 2) {
      // Navigate to Transfer screen via FAB
      _openTransferScreen();
    } else {
      setState(() => _selectedIndex = index);
    }
  }

  /// Opens the transfer money screen.
  void _openTransferScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransferScreen(appState: widget.appState),
      ),
    );
  }

  /// Opens the full transaction list screen.
  void _openTransactionList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransactionListScreen(appState: widget.appState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderSection(
              userName: widget.appState.currentUser?.name ?? 'Guest',
            ),
            BankCardWidget(balance: widget.appState.balance),
            ActionGridSection(onTransferTap: _openTransferScreen),
            TransactionHistorySection(
              transactions: widget.appState.transactions,
              onSeeAll: _openTransactionList,
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', 0),
          _buildNavItem(Icons.wallet, 'Account', 1),
          const SizedBox(width: 40),
          _buildNavItem(Icons.folder, 'Apply', 3),
          _buildNavItem(Icons.logout, 'Logout', 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    // Special handling for the Logout button
    if (index == 4) {
      return InkWell(
        onTap: widget.onLogout,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.grey),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      );
    }

    final isSelected = _selectedIndex == index;
    final color = isSelected ? primaryBlue : Colors.grey;
    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color),
          Text(label, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: _openTransferScreen,
      backgroundColor: primaryBlue,
      shape: const CircleBorder(),
      child: const Icon(
        Icons.send,
        color: Colors.white,
        semanticLabel: 'Transfer Money',
      ),
    );
  }
}
