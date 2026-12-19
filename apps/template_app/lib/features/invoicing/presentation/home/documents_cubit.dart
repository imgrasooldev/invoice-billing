import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../data/invoice_reminders.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../preview/payment_sheet.dart' show PaymentEntry;

enum DocumentFilter { all, unpaid, overdue, paid, invoices, estimates }

enum DocumentsStatus { loading, ready, failure }

/// The money overview at the top of the home screen.
class DocumentsSummary extends Equatable {
  const new({
    this.outstandingMinor = 0,
    this.paidThisMonthMinor = 0,
    this.overdueMinor = 0,
  });

  final int outstandingMinor;
  final int paidThisMonthMinor;
  final int overdueMinor;

  @override
  List<Object?> get props => [
    outstandingMinor,
    paidThisMonthMinor,
    overdueMinor,
  ];
}

class DocumentsState extends Equatable {
  const new({
    this.status = DocumentsStatus.loading,
    this.all = const [],
    this.filter = DocumentFilter.all,
    this.query = '',
    this.profile,
    this.today,
    this.repeatsMade = 0,
    this.showSearch = false,
  });

  final DocumentsStatus status;

  /// Draft copies of repeating invoices made when the app opened.
  final int repeatsMade;
  final List<Document> all;
  final DocumentFilter filter;

  /// Search text: client name or document number.
  final String query;
  final BusinessProfile? profile;

  /// The user's local date, for "overdue". Set when data arrives.
  final DateTime? today;

  /// The search field is open.
  final bool showSearch;

  String get currencyCode => profile?.currencyCode ?? 'EUR';

  bool _matches(Document d, DocumentFilter f) => switch (f) {
    DocumentFilter.all => true,
    DocumentFilter.unpaid => d.isOutstanding,
    DocumentFilter.overdue => today != null && d.isOverdue(today!),
    DocumentFilter.paid => d.isInvoice && d.status == DocumentStatus.paid,
    DocumentFilter.invoices => !d.isEstimate,
    DocumentFilter.estimates => d.isEstimate,
  };

  /// How many documents each filter shows (ignoring the search).
  int count(DocumentFilter f) => all.where((d) => _matches(d, f)).length;

  /// Invoices still owed money, oldest due first.
  List<Document> get outstanding =>
      all.where((d) => d.isOutstanding).toList()
        ..sort((a, b) => a.dueDate.compareTo(b.dueDate));

  List<Document> get visible {
    final search = query.trim().toLowerCase();
    return [
      for (final d in all)
        if (_matches(d, filter) &&
            (search.isEmpty ||
                d.clientName.toLowerCase().contains(search) ||
                d.number.toLowerCase().contains(search)))
          d,
    ];
  }

  bool get isEmpty => status == DocumentsStatus.ready && all.isEmpty;

  DocumentsSummary get summary {
    final day = today;
    if (day == null) return const DocumentsSummary();
    var outstanding = 0;
    var paid = 0;
    var overdue = 0;
    for (final d in all.where((d) => d.currencyCode == currencyCode)) {
      if (d.isOutstanding) outstanding += d.balanceMinor;
      if (d.isOverdue(day)) overdue += d.balanceMinor;
      if (d.status == DocumentStatus.voided) continue;
      for (final p in d.receipts.where((p) => p.method.isMoney)) {
        final on = p.receivedOn;
        if (on.year == day.year && on.month == day.month) {
          paid += p.amountMinor;
        }
      }
    }
    return DocumentsSummary(
      outstandingMinor: outstanding,
      paidThisMonthMinor: paid,
      overdueMinor: overdue,
    );
  }

  DocumentsState copyWith({
    DocumentsStatus? status,
    List<Document>? all,
    DocumentFilter? filter,
    String? query,
    BusinessProfile? profile,
    DateTime? today,
    int? repeatsMade,
    bool? showSearch,
  }) => DocumentsState(
    status: status ?? this.status,
    all: all ?? this.all,
    filter: filter ?? this.filter,
    query: query ?? this.query,
    profile: profile ?? this.profile,
    today: today ?? this.today,
    repeatsMade: repeatsMade ?? this.repeatsMade,
    showSearch: showSearch ?? this.showSearch,
  );

  @override
  List<Object?> get props => [
    status,
    all,
    filter,
    query,
    profile,
    today,
    repeatsMade,
    showSearch,
  ];
}

/// Home: every estimate and invoice, live from the database.
class DocumentsCubit extends Cubit<DocumentsState> {
  new(this._documents, this._profiles, this._clock, {this.reminders})
    : super(const DocumentsState());

  /// Re-plans device reminders whenever the documents change.
  final InvoiceReminders? reminders;

  final DocumentRepository _documents;
  final BusinessProfileRepository _profiles;
  final Clock _clock;
  final _subscriptions = <StreamSubscription<Object?>>[];

  void start() {
    _subscriptions
      ..add(
        _documents.watchDocuments().listen(
          (docs) {
            emit(
              state.copyWith(
                status: DocumentsStatus.ready,
                all: docs,
                today: _today(),
              ),
            );
            unawaited(reminders?.sync(docs, now: _clock.nowUtc().toLocal()));
          },
          onError: (Object _, StackTrace _) =>
              emit(state.copyWith(status: DocumentsStatus.failure)),
        ),
      )
      ..add(
        _profiles.watchProfile().listen(
          (profile) => emit(state.copyWith(profile: profile)),
        ),
      );
    unawaited(_makeDueRepeats());
  }

  Future<void> _makeDueRepeats() async {
    final day = _today();
    final made = await _documents.createDueRepeats(
      DateTime.utc(day.year, day.month, day.day),
    );
    final count = made.valueOrNull ?? 0;
    if (count > 0 && !isClosed) emit(state.copyWith(repeatsMade: count));
  }

  void setFilter(DocumentFilter filter) => emit(state.copyWith(filter: filter));

  void setQuery(String query) => emit(state.copyWith(query: query));

  /// Opens or closes search; closing clears it.
  void toggleSearch() => emit(
    state.showSearch
        ? state.copyWith(showSearch: false, query: '')
        : state.copyWith(showSearch: true),
  );

  /// Records a payment from the home screen's "Payment" shortcut.
  Future<bool> recordPayment(Document invoice, PaymentEntry entry) async {
    final result = await _documents.recordPayment(
      invoice.id,
      amountMinor: entry.amountMinor,
      receivedOn: entry.receivedOn,
      method: entry.method,
      note: entry.note,
    );
    return result.isOk;
  }

  DateTime _today() {
    final now = _clock.nowUtc().toLocal();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  Future<void> close() async {
    for (final s in _subscriptions) {
      await s.cancel();
    }
    await super.close();
  }
}
