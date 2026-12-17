import 'package:equatable/equatable.dart';

/// The kind of work the business does. It picks the starter price list.
enum Trade { plumber, electrician, painter, cleaner, handyman, other }

/// A ready-made line the user can add with one tap and edit afterwards.
class CatalogItem extends Equatable {
  const new({
    required this.description,
    required this.unitPriceMinor,
    this.unit = '',
    this.quantityMilli = 1000,
  });

  final String description;
  final int unitPriceMinor;
  final String unit;
  final int quantityMilli;

  @override
  List<Object?> get props => [description, unitPriceMinor, unit, quantityMilli];
}

/// Starter price lists. Prices are typical examples in minor units of the
/// business currency; every one is editable on the document.
abstract final class TradeCatalog {
  static const _labour = CatalogItem(
    description: 'Labour',
    unitPriceMinor: 6000,
    unit: 'h',
  );
  static const _callOut = CatalogItem(
    description: 'Call-out fee',
    unitPriceMinor: 8000,
  );
  static const _materials = CatalogItem(
    description: 'Materials',
    unitPriceMinor: 0,
  );

  static List<CatalogItem> forTrade(Trade trade) => switch (trade) {
    Trade.plumber => const [
      _labour,
      _callOut,
      CatalogItem(description: 'Replace mixer tap', unitPriceMinor: 18500),
      CatalogItem(description: 'Unblock drain', unitPriceMinor: 12000),
      CatalogItem(
        description: 'Copper pipe 15 mm',
        unitPriceMinor: 943,
        unit: 'm',
      ),
      CatalogItem(description: 'Boiler service', unitPriceMinor: 11000),
      _materials,
    ],
    Trade.electrician => const [
      _labour,
      _callOut,
      CatalogItem(description: 'Install socket', unitPriceMinor: 7500),
      CatalogItem(description: 'Install light fitting', unitPriceMinor: 6500),
      CatalogItem(description: 'Consumer unit upgrade', unitPriceMinor: 55000),
      CatalogItem(description: 'Safety inspection', unitPriceMinor: 15000),
      _materials,
    ],
    Trade.painter => const [
      _labour,
      CatalogItem(
        description: 'Paint walls (2 coats)',
        unitPriceMinor: 900,
        unit: 'm²',
      ),
      CatalogItem(
        description: 'Paint ceiling',
        unitPriceMinor: 1100,
        unit: 'm²',
      ),
      CatalogItem(
        description: 'Wallpaper removal',
        unitPriceMinor: 700,
        unit: 'm²',
      ),
      CatalogItem(description: 'Paint door', unitPriceMinor: 6000),
      _materials,
    ],
    Trade.cleaner => const [
      CatalogItem(
        description: 'Regular clean',
        unitPriceMinor: 2500,
        unit: 'h',
      ),
      CatalogItem(description: 'Deep clean', unitPriceMinor: 3200, unit: 'h'),
      CatalogItem(description: 'End of tenancy clean', unitPriceMinor: 25000),
      CatalogItem(description: 'Window cleaning', unitPriceMinor: 6000),
      CatalogItem(description: 'Oven clean', unitPriceMinor: 7000),
      _materials,
    ],
    Trade.handyman => const [
      _labour,
      _callOut,
      CatalogItem(description: 'Assemble furniture', unitPriceMinor: 5000),
      CatalogItem(
        description: 'Hang shelves or pictures',
        unitPriceMinor: 4000,
      ),
      CatalogItem(description: 'Repair door or lock', unitPriceMinor: 6500),
      _materials,
    ],
    Trade.other => const [_labour, _callOut, _materials],
  };
}
