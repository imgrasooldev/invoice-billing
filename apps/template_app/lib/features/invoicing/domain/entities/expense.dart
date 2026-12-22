import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

/// What money was spent on. Kept short and trade-shaped, so the year's
/// costs can be handed to an accountant by kind.
enum ExpenseCategory {
  materials,
  tools,
  fuel,
  vehicle,
  phone,
  office,
  insurance,
  travel,

  /// Trips in the business's own vehicle, claimed per km at a flat rate.
  mileage,
  other,
}

/// Money the business spent: a receipt from the builders' merchant, fuel,
/// a phone bill. Kept on the phone with a photo of the receipt.
class Expense extends Equatable {
  const new({
    required this.id,
    required this.spentOn,
    required this.category,
    required this.amountMinor,
    required this.currencyCode,
    required this.createdAt,
    required this.updatedAt,
    this.supplier = '',
    this.description = '',
    this.vatMinor = 0,
    this.receiptJpg,
    this.distanceMilli = 0,
  });

  final String id;

  /// Calendar date (UTC midnight), as on the receipt.
  final DateTime spentOn;
  final ExpenseCategory category;

  /// What was paid, VAT included.
  final int amountMinor;

  /// The VAT inside [amountMinor], as printed on the receipt (0 = none).
  final int vatMinor;
  final String currencyCode;

  /// Who was paid: the shop, the garage.
  final String supplier;
  final String description;

  /// A photo of the receipt, made smaller before it is stored.
  final Uint8List? receiptJpg;

  /// Mileage: the trip's length in thousandths of a km (or mile).
  final int distanceMilli;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// [amountMinor] without its VAT.
  int get netMinor => amountMinor - vatMinor;

  bool get hasReceipt => receiptJpg != null;

  /// The supplier, else the description: how the expense is listed.
  String get title => supplier.trim().isNotEmpty ? supplier : description;

  @override
  List<Object?> get props => [
    id,
    spentOn,
    category,
    amountMinor,
    vatMinor,
    currencyCode,
    supplier,
    description,
    receiptJpg,
    distanceMilli,
    createdAt,
    updatedAt,
  ];
}

/// What the expense form holds before saving; `id` is null for a new one.
class ExpenseDraft extends Equatable {
  const new({
    required this.spentOn,
    required this.currencyCode,
    this.id,
    this.category = ExpenseCategory.materials,
    this.amountMinor = 0,
    this.vatMinor = 0,
    this.supplier = '',
    this.description = '',
    this.receiptJpg,
    this.distanceMilli = 0,
  });

  factory fromExpense(Expense e) => ExpenseDraft(
    id: e.id,
    spentOn: e.spentOn,
    currencyCode: e.currencyCode,
    category: e.category,
    amountMinor: e.amountMinor,
    vatMinor: e.vatMinor,
    supplier: e.supplier,
    description: e.description,
    receiptJpg: e.receiptJpg,
    distanceMilli: e.distanceMilli,
  );

  static const amountRequired = 'amount_required';
  static const vatTooHigh = 'vat_too_high';
  static const nameRequired = 'name_required';
  static const distanceRequired = 'distance_required';

  final String? id;
  final DateTime spentOn;
  final String currencyCode;
  final ExpenseCategory category;
  final int amountMinor;
  final int vatMinor;
  final String supplier;
  final String description;
  final Uint8List? receiptJpg;
  final int distanceMilli;

  bool get isNew => id == null;
  bool get isTrip => category == ExpenseCategory.mileage;

  ValidationFailure? validate() {
    final errors = <String, String>{
      if (amountMinor <= 0) 'amount': amountRequired,
      if (vatMinor < 0 || (amountMinor > 0 && vatMinor >= amountMinor))
        'vat': vatTooHigh,
      if (supplier.trim().isEmpty && description.trim().isEmpty)
        'supplier': nameRequired,
      if (isTrip && distanceMilli <= 0) 'distance': distanceRequired,
    };
    return errors.isEmpty ? null : ValidationFailure(fieldErrors: errors);
  }

  ExpenseDraft copyWith({
    DateTime? spentOn,
    ExpenseCategory? category,
    int? amountMinor,
    int? vatMinor,
    String? supplier,
    String? description,
    Uint8List? receiptJpg,
    bool clearReceipt = false,
    int? distanceMilli,
  }) => ExpenseDraft(
    id: id,
    spentOn: spentOn ?? this.spentOn,
    currencyCode: currencyCode,
    category: category ?? this.category,
    amountMinor: amountMinor ?? this.amountMinor,
    vatMinor: vatMinor ?? this.vatMinor,
    supplier: supplier ?? this.supplier,
    description: description ?? this.description,
    receiptJpg: clearReceipt ? null : receiptJpg ?? this.receiptJpg,
    distanceMilli: distanceMilli ?? this.distanceMilli,
  );

  @override
  List<Object?> get props => [
    id,
    spentOn,
    currencyCode,
    category,
    amountMinor,
    vatMinor,
    supplier,
    description,
    receiptJpg,
    distanceMilli,
  ];
}
