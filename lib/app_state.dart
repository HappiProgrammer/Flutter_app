import 'dart:math';
import 'package:flutter/foundation.dart';
import 'auth/user_model.dart';
import 'models/card_model.dart';
import 'transactions/transaction_model.dart';

/// Central application state. Holds all in-memory mock data and exposes
/// methods that mutate it. The UI layer calls [onChanged] after mutations
/// so the top-level widget can call setState and rebuild.
class AppState {
  // ─── Auth ────────────────────────────────────────────────────────────────
  bool isLoggedIn = false;
  UserModel? currentUser;

  /// Hardcoded dummy credentials.
  static const String _dummyEmail = 'user@bank.com';
  static const String _dummyPassword = '1234';
  static const String _dummyName = 'John Doe';

  // ─── Balance ─────────────────────────────────────────────────────────────
  double balance = 12450.00;

  // ─── Transactions ────────────────────────────────────────────────────────
  late List<TransactionModel> transactions = _buildDummyTransactions();

  // ─── Cards ───────────────────────────────────────────────────────────────
  late List<CardModel> cards = _buildDummyCards();

  // ─── Callback for UI rebuild ─────────────────────────────────────────────
  VoidCallback? onChanged;

  /// Notifies the UI that state has changed and it should rebuild.
  void notifyListeners() => onChanged?.call();

  // ─── Auth methods ────────────────────────────────────────────────────────

  /// Validates email and password against hardcoded credentials.
  /// Returns null on success, or an error message on failure.
  String? login(String email, String password) {
    if (email.trim().isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Enter a valid email address';
    if (password.trim().isEmpty) return 'Password is required';

    if (email.trim() == _dummyEmail && password == _dummyPassword) {
      currentUser = UserModel(id: '1', email: email.trim(), name: _dummyName);
      isLoggedIn = true;
      notifyListeners();
      return null; // success
    }
    return 'Invalid email or password';
  }

  /// Logs the user out and resets to initial state.
  void logout() {
    isLoggedIn = false;
    currentUser = null;
    notifyListeners();
  }

  // ─── Transfer ────────────────────────────────────────────────────────────

  /// Processes a money transfer.
  /// Returns null on success, or an error message on failure.
  /// On success: deducts [amount] from balance and adds a new debit transaction.
  String? processTransfer(String recipient, double amount) {
    if (recipient.trim().isEmpty) return 'Recipient is required';
    if (amount <= 0) return 'Amount must be greater than zero';
    if (amount > balance) return 'Insufficient balance';

    // Deduct balance
    balance -= amount;

    // Create a new debit transaction
    final newTx = TransactionModel(
      id: Random().nextInt(999999).toString().padLeft(6, '0'),
      userId: currentUser?.id ?? '1',
      title: 'Transfer to $recipient',
      category: 'Transfer',
      amount: amount,
      date: DateTime.now(),
      status: 'completed',
      type: 'debit',
    );
    transactions.insert(0, newTx); // newest first

    notifyListeners();
    return null; // success
  }

  // ─── Card management ─────────────────────────────────────────────────────

  /// Toggles a card between active and frozen status.
  void toggleCardFrozen(int index) {
    if (index >= 0 && index < cards.length) {
      cards[index].isFrozen = !cards[index].isFrozen;
      notifyListeners();
    }
  }

  // ─── Dummy data builders ─────────────────────────────────────────────────

  static List<TransactionModel> _buildDummyTransactions() {
    final now = DateTime.now();
    return [
      TransactionModel(
        id: '100001', userId: '1', title: 'Grocery Store',
        category: 'Shopping', amount: 45.00, date: now.subtract(const Duration(days: 1)),
        status: 'completed', type: 'debit',
      ),
      TransactionModel(
        id: '100002', userId: '1', title: 'Salary Deposit',
        category: 'Income', amount: 3500.00, date: now.subtract(const Duration(days: 2)),
        status: 'completed', type: 'credit',
      ),
      TransactionModel(
        id: '100003', userId: '1', title: 'Electric Bill',
        category: 'Utilities', amount: 120.50, date: now.subtract(const Duration(days: 3)),
        status: 'completed', type: 'debit',
      ),
      TransactionModel(
        id: '100004', userId: '1', title: 'Coffee Shop',
        category: 'Food', amount: 8.75, date: now.subtract(const Duration(days: 4)),
        status: 'completed', type: 'debit',
      ),
      TransactionModel(
        id: '100005', userId: '1', title: 'Freelance Payment',
        category: 'Income', amount: 800.00, date: now.subtract(const Duration(days: 5)),
        status: 'completed', type: 'credit',
      ),
      TransactionModel(
        id: '100006', userId: '1', title: 'Gas Station',
        category: 'Transport', amount: 55.00, date: now.subtract(const Duration(days: 6)),
        status: 'completed', type: 'debit',
      ),
      TransactionModel(
        id: '100007', userId: '1', title: 'Online Subscription',
        category: 'Entertainment', amount: 14.99, date: now.subtract(const Duration(days: 7)),
        status: 'completed', type: 'debit',
      ),
      TransactionModel(
        id: '100008', userId: '1', title: 'Refund',
        category: 'Shopping', amount: 29.99, date: now.subtract(const Duration(days: 8)),
        status: 'completed', type: 'credit',
      ),
    ];
  }

  static List<CardModel> _buildDummyCards() {
    return [
      CardModel(
        id: 'card1',
        cardNumber: '**** **** **** 1234',
        cardHolder: 'John Doe',
        expiryDate: '12/27',
        cardType: 'VISA',
      ),
      CardModel(
        id: 'card2',
        cardNumber: '**** **** **** 5678',
        cardHolder: 'John Doe',
        expiryDate: '06/28',
        cardType: 'MasterCard',
      ),
    ];
  }
}
