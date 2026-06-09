import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models/card_model.dart';

/// Screen that displays the user's bank cards and allows toggling
/// each card between active and frozen status.
class CardsScreen extends StatelessWidget {
  final AppState appState;

  const CardsScreen({super.key, required this.appState});

  static const Color primaryBlue = Color(0xFF1E3ABA);
  static const Color secondaryBlue = Color(0xFF4C1D95);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cards')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: appState.cards.length,
        itemBuilder: (context, index) {
          final card = appState.cards[index];
          return _buildCardTile(context, card, index);
        },
      ),
    );
  }

  /// Builds a visual card tile with card details and a freeze/unfreeze toggle.
  Widget _buildCardTile(BuildContext context, CardModel card, int index) {
    final isFrozen = card.isFrozen;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: isFrozen
            ? const LinearGradient(
                colors: [Colors.grey, Colors.grey],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : const LinearGradient(
                colors: [primaryBlue, secondaryBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card type and status badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                card.cardType,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isFrozen
                      ? Colors.red.withValues(alpha: 0.8)
                      : Colors.green.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  isFrozen ? 'Frozen' : 'Active',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Masked card number
          Text(
            card.cardNumber,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 16),
          // Cardholder name and expiry
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Card Holder',
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                  Text(
                    card.cardHolder,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Expires',
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                  Text(
                    card.expiryDate,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Freeze / Unfreeze toggle button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => appState.toggleCardFrozen(index),
              icon: Icon(
                isFrozen ? Icons.lock_open : Icons.ac_unit,
                color: Colors.white,
              ),
              label: Text(
                isFrozen ? 'Unfreeze Card' : 'Freeze Card',
                style: const TextStyle(color: Colors.white),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white54),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
