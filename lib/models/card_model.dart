/// Model representing a bank card (debit/credit).
class CardModel {
  final String id;
  final String cardNumber; // Masked, e.g. '**** **** **** 1234'
  final String cardHolder;
  final String expiryDate;
  final String cardType; // e.g. 'VISA', 'MasterCard'
  bool isFrozen;

  CardModel({
    required this.id,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cardType,
    this.isFrozen = false,
  });
}
