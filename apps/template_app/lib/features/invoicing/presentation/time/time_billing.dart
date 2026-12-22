import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/line_item.dart';
import '../../domain/entities/time_entry.dart';
import '../../domain/entities/trade.dart';
import '../../domain/repositories/invoicing_repositories.dart';

/// Turns logged hours into a draft invoice: one labour line per entry,
/// then marks the entries billed so they are not charged twice.
class TimeBilling {
  const new({
    required this.documents,
    required this.time,
    required this.profiles,
    required this.clock,
  });

  final DocumentRepository documents;
  final TimeEntryRepository time;
  final BusinessProfileRepository profiles;
  final Clock clock;

  /// The hourly rate offered first: the trade's usual hourly line.
  static int usualHourlyRate(BusinessProfile? profile) {
    for (final item in TradeCatalog.forTrade(profile?.trade ?? Trade.other)) {
      if (LineItem.isTimeUnit(item.unit)) return item.unitPriceMinor;
    }
    return 0;
  }

  /// Creates the draft and returns its id. [describe] words each line
  /// (date and note) in the app's language; [unit] is the hour unit shown.
  Future<Result<String>> bill({
    required List<TimeEntry> entries,
    required Client client,
    required int hourlyRateMinor,
    required String Function(TimeEntry entry) describe,
    required String unit,
  }) async {
    final now = clock.nowUtc();
    final done = [
      for (final e in entries)
        if (!e.isRunning && !e.isBilled && e.minutes(now) > 0) e,
    ]..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    if (done.isEmpty) {
      return const Result.err(
        ValidationFailure(fieldErrors: {'lines': DocumentDraft.linesRequired}),
      );
    }
    final profile = (await profiles.getProfile()).valueOrNull;
    final local = now.toLocal();
    final today = DateTime.utc(local.year, local.month, local.day);
    final draft = DocumentDraft(
      kind: DocumentKind.invoice,
      clientId: client.id,
      issueDate: today,
      dueDate: today.add(Duration(days: profile?.paymentTermsDays ?? 14)),
      notes: profile?.invoiceNotes ?? '',
      pricesIncludeTax:
          (profile?.vatRegistered ?? false) &&
          (profile?.pricesIncludeTax ?? false),
      withholdingBasisPoints: profile?.withholdingBasisPoints ?? 0,
      lines: [
        for (final e in done)
          LineItem(
            description: describe(e),
            quantityMilli: e.hoursMilli(now),
            unitPriceMinor: hourlyRateMinor,
            unit: unit,
            isLabour: true,
            taxRateBasisPoints: profile?.newLineTaxRate ?? 0,
          ),
      ],
    );
    switch (await documents.saveDocument(draft)) {
      case Ok(value: final invoice):
        final marked = await time.markBilled([
          for (final e in done) e.id,
        ], invoice.id);
        return switch (marked) {
          Ok() => Result.ok(invoice.id),
          Err(:final failure) => Result.err(failure),
        };
      case Err(:final failure):
        return Result.err(failure);
    }
  }
}
