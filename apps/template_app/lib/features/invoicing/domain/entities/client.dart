import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

/// Someone the business sends estimates and invoices to.
class Client extends Equatable {
  const new({
    required this.id,
    required this.name,
    this.email = '',
    this.phone = '',
    this.address = '',
    this.vatNumber = '',
  });

  final String id;
  final String name;
  final String email;
  final String phone;

  /// Multi-line postal address, printed as written.
  final String address;

  /// The client's own VAT number, for business customers (reverse charge).
  final String vatNumber;

  /// Up to two letters for the avatar: "Sophie Laurent" → "SL".
  String get initials {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    return words.take(2).map((w) => w[0].toUpperCase()).join();
  }

  @override
  List<Object?> get props => [id, name, email, phone, address, vatNumber];
}

/// What the user typed for a client. `id` is null for a new one.
class ClientDraft extends Equatable {
  const new({
    required this.name,
    this.id,
    this.email = '',
    this.phone = '',
    this.address = '',
    this.vatNumber = '',
  });

  static const nameMaxLength = 120;

  static const nameRequired = 'name_required';
  static const nameTooLong = 'name_too_long';
  static const emailInvalid = 'email_invalid';

  final String? id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String vatNumber;

  bool get isNew => id == null;

  ValidationFailure? validate() {
    final name = this.name.trim();
    final email = this.email.trim();
    final errors = <String, String>{
      if (name.isEmpty) 'name': nameRequired,
      if (name.length > nameMaxLength) 'name': nameTooLong,
      if (email.isNotEmpty && !_email.hasMatch(email)) 'email': emailInvalid,
    };
    return errors.isEmpty ? null : ValidationFailure(fieldErrors: errors);
  }

  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  List<Object?> get props => [id, name, email, phone, address, vatNumber];
}
