import 'payment_method.dart';

class TransactionRecord {
  final String id;
  final String promoId;
  final double amountPaid;
  final PaymentMethod method;
  final DateTime createdAt;

  TransactionRecord({
    required this.id,
    required this.promoId,
    required this.amountPaid,
    required this.method,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}
