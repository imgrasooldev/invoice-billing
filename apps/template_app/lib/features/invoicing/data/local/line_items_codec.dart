import 'dart:convert';

import '../../domain/entities/line_item.dart';

/// Lines ⇄ the JSON text stored on a document row. Keys are short and
/// stable: renaming a Dart field must never change stored data.
abstract final class LineItemsCodec {
  static String encode(List<LineItem> lines) => jsonEncode([
    for (final line in lines)
      {
        'd': line.description,
        'q': line.quantityMilli,
        'p': line.unitPriceMinor,
        't': line.taxRateBasisPoints,
        if (line.unit.isNotEmpty) 'u': line.unit,
        if (line.discountBasisPoints != 0) 'x': line.discountBasisPoints,
        if (line.isLabour) 'l': 1,
      },
  ]);

  static List<LineItem> decode(String json) => [
    for (final item in jsonDecode(json) as List<Object?>)
      if (item case final Map<String, Object?> map)
        LineItem(
          description: map['d'] as String? ?? '',
          quantityMilli: map['q'] as int? ?? 0,
          unitPriceMinor: map['p'] as int? ?? 0,
          taxRateBasisPoints: map['t'] as int? ?? 0,
          unit: map['u'] as String? ?? '',
          discountBasisPoints: map['x'] as int? ?? 0,
          isLabour: map['l'] == 1,
        ),
  ];
}
