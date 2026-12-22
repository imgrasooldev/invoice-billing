import 'package:equatable/equatable.dart';

/// Time worked on a job: a running timer (no [endedAt] yet) or a finished
/// stretch. Billed entries point at the invoice that charged them.
class TimeEntry extends Equatable {
  const new({
    required this.id,
    required this.startedAt,
    required this.createdAt,
    required this.updatedAt,
    this.endedAt,
    this.clientId,
    this.clientName = '',
    this.note = '',
    this.invoiceId,
  });

  final String id;

  /// Real moments (UTC), not calendar dates.
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? clientId;

  /// Copied in, so the entry still reads right if the client is renamed.
  final String clientName;
  final String note;

  /// The invoice these hours went on; null while not billed.
  final String? invoiceId;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isRunning => endedAt == null;
  bool get isBilled => invoiceId != null;

  Duration elapsed(DateTime now) => (endedAt ?? now).difference(startedAt);

  /// Whole minutes worked, any started minute counted.
  int minutes(DateTime now) {
    final seconds = elapsed(now).inSeconds;
    return seconds <= 0 ? 0 : (seconds + 59) ~/ 60;
  }

  /// Hours in thousandths, as invoice lines hold quantities: 90 min = 1500.
  int hoursMilli(DateTime now) => (minutes(now) * 1000 + 30) ~/ 60;

  @override
  List<Object?> get props => [
    id,
    startedAt,
    endedAt,
    clientId,
    clientName,
    note,
    invoiceId,
    createdAt,
    updatedAt,
  ];
}
