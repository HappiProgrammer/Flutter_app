import 'package:flutter/material.dart';

/// Data class for each action grid button.
class ActionItem {
  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback? onTap;

  const ActionItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.onTap,
  });
}

/// Grid of quick-action buttons (Transfer, Payment, Shop, Other).
class ActionGridSection extends StatelessWidget {
  /// Called when the Transfer button is tapped.
  final VoidCallback? onTransferTap;

  const ActionGridSection({super.key, this.onTransferTap});

  static const Color primaryBlue = Color(0xFF1E3ABA);

  @override
  Widget build(BuildContext context) {
    // Build action items with the Transfer callback wired up.
    final actionItems = [
      ActionItem(
        icon: Icons.sync_alt,
        label: 'Transfer',
        iconColor: primaryBlue,
        onTap: onTransferTap,
      ),
      const ActionItem(
        icon: Icons.wallet_outlined,
        label: 'Payment',
        iconColor: primaryBlue,
      ),
      const ActionItem(
        icon: Icons.shopping_cart_outlined,
        label: 'Shop',
        iconColor: primaryBlue,
      ),
      const ActionItem(
        icon: Icons.apps,
        label: 'Other',
        iconColor: primaryBlue,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What would you like to do today?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          GridView.count(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            crossAxisCount: 4,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.8,
            children: actionItems
                .map((item) => _ActionButton(item: item))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final ActionItem item;
  const _ActionButton({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, color: item.iconColor, size: 30),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
