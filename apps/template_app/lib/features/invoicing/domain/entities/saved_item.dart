import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

/// A product or service the business sells often, kept in its own price
/// list so a line can be added in one tap.
class SavedItem extends Equatable {
  const new({
    required this.id,
    required this.description,
    required this.unitPriceMinor,
    this.unit = '',
  });

  final String id;
  final String description;
  final int unitPriceMinor;
  final String unit;

  @override
  List<Object?> get props => [id, description, unitPriceMinor, unit];
}

/// What the item form holds; `id` is null for a new item.
class SavedItemDraft extends Equatable {
  const new({
    required this.description,
    required this.unitPriceMinor,
    this.unit = '',
    this.id,
  });

  static const descriptionMaxLength = 200;
  static const descriptionRequired = 'description_required';
  static const priceNegative = 'price_negative';

  final String? id;
  final String description;
  final int unitPriceMinor;
  final String unit;

  ValidationFailure? validate() {
    final errors = <String, String>{
      if (description.trim().isEmpty) 'description': descriptionRequired,
      if (unitPriceMinor < 0) 'price': priceNegative,
    };
    return errors.isEmpty ? null : ValidationFailure(fieldErrors: errors);
  }

  @override
  List<Object?> get props => [id, description, unitPriceMinor, unit];
}
