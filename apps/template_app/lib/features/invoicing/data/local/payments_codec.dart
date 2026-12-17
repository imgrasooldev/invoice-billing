import 'dart:convert';

import '../../domain/entities/payment.dart';

/// Payments are stored as JSON on their invoice's row, like its lines.
abstract final class PaymentsCodec {
  static String encode(List<Payment> payments) => jsonEncode([
    for (final p in payments)
      {
        'id': p.id,
        'a': p.amountMinor,
        'on': p.receivedOn.toUtc().toIso8601String(),
        'm': p.method.name,
        if (p.note.isNotEmpty) 'n': p.note,
      },
  ]);

  static List<Payment> decode(String json) {
    if (json.isEmpty) return const [];
    return [
      for (final item in jsonDecode(json) as List<Object?>)
        if (item case final Map<String, Object?> map)
          Payment(
            id: map['id'] as String? ?? '',
            amountMinor: map['a'] as int? ?? 0,
            receivedOn:
                DateTime.tryParse(map['on'] as String? ?? '')?.toUtc() ??
                DateTime.utc(1970),
            method:
                PaymentMethod.values.asNameMap()[map['m']] ??
                PaymentMethod.other,
            note: map['n'] as String? ?? '',
          ),
    ];
  }
}
