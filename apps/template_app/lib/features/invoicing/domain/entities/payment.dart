import 'package:equatable/equatable.dart';

enum PaymentMethod { bankTransfer, card, cash, other }

/// Money received against an invoice. An invoice can be paid in parts.
class Payment extends Equatable {
  const new({
    required this.id,
    required this.amountMinor,
    required this.receivedOn,
    this.method = PaymentMethod.bankTransfer,
    this.note = '',
  });

  final String id;
  final int amountMinor;

  /// The user's calendar date, stored as UTC midnight.
  final DateTime receivedOn;
  final PaymentMethod method;
  final String note;

  static const amountRequired = 'amount_required';

  @override
  List<Object?> get props => [id, amountMinor, receivedOn, method, note];
}
