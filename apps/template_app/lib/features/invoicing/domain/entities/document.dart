import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

import 'document_totals.dart';
import 'line_item.dart';
import 'payment.dart';

enum DocumentKind {
  estimate('EST'),
  invoice('INV');

  new(this.prefix);

  /// Start of the document number: `EST-2027-001`.
  final String prefix;
}

enum DocumentStatus {
  draft,
  sent,

  /// Estimates only: the client said yes.
  accepted,

  /// Invoices only.
  paid,

  /// Cancelled. Issued invoices are voided, never deleted, so the number
  /// sequence has no gaps (an EU VAT rule).
  voided,
}

/// An estimate (quote) or an invoice.
///
/// The client's name and address are copied in when the document is saved:
/// an issued invoice must keep showing what was sent, even if the client's
/// details change later.
class Document extends Equatable {
  const new({
    required this.id,
    required this.kind,
    required this.number,
    required this.status,
    required this.issueDate,
    required this.dueDate,
    required this.currencyCode,
    required this.lines,
    required this.createdAt,
    required this.updatedAt,
    this.clientId,
    this.clientName = '',
    this.clientAddress = '',
    this.clientVatNumber = '',
    this.notes = '',
    this.depositPercent = 0,
    this.discountBasisPoints = 0,
    this.sourceEstimateId,
    this.paidAt,
    this.payments = const [],
    this.repeatMonths = 0,
    this.nextRepeatOn,
  });

  final String id;
  final DocumentKind kind;

  /// Sequential per kind and year, e.g. `INV-2027-014`.
  final String number;
  final DocumentStatus status;

  /// Calendar dates (time part unused), UTC midnight.
  final DateTime issueDate;

  /// Invoice: payment due. Estimate: valid until.
  final DateTime dueDate;
  final String currencyCode;
  final List<LineItem> lines;
  final String? clientId;
  final String clientName;
  final String clientAddress;
  final String clientVatNumber;
  final String notes;
  final int depositPercent;

  /// Discount on the net amount, 1000 = 10 %.
  final int discountBasisPoints;

  /// The estimate an invoice was made from, if any.
  final String? sourceEstimateId;

  /// Set when the invoice is paid in full: the date of the last payment.
  final DateTime? paidAt;

  /// Money received so far, oldest first.
  final List<Payment> payments;

  /// Invoices only: a new draft copy is made every this many months
  /// (0 = never), next on [nextRepeatOn].
  final int repeatMonths;
  final DateTime? nextRepeatOn;
  final DateTime createdAt;
  final DateTime updatedAt;

  DocumentTotals get totals => DocumentTotals.of(
    lines,
    depositPercent: depositPercent,
    discountBasisPoints: discountBasisPoints,
  );

  bool get isInvoice => kind == DocumentKind.invoice;

  bool get repeats => repeatMonths > 0 && nextRepeatOn != null;

  /// Money received, with an invoice marked paid before payments were
  /// tracked counted as one payment on its paid date.
  List<Payment> get receipts => switch ((payments, status, paidAt)) {
    ([], DocumentStatus.paid, final DateTime on) => [
      Payment(id: id, amountMinor: totals.totalMinor, receivedOn: on),
    ],
    _ => payments,
  };

  int get paidMinor => receipts.fold(0, (sum, p) => sum + p.amountMinor);

  /// What the client still owes; never below zero.
  int get balanceMinor {
    final left = totals.totalMinor - paidMinor;
    return left < 0 ? 0 : left;
  }

  /// Some money received, but not all.
  bool get isPartlyPaid =>
      status == DocumentStatus.sent && paidMinor > 0 && balanceMinor > 0;

  /// Unpaid, sent invoice whose due date is before [today].
  bool isOverdue(DateTime today) =>
      isInvoice &&
      status == DocumentStatus.sent &&
      dueDate.isBefore(DateTime.utc(today.year, today.month, today.day));

  /// Still counts towards "waiting to be paid".
  bool get isOutstanding => isInvoice && status == DocumentStatus.sent;

  Document copyWith({
    DocumentStatus? status,
    DateTime? paidAt,
    bool clearPaidAt = false,
    List<Payment>? payments,
    int? repeatMonths,
    DateTime? nextRepeatOn,
    bool clearNextRepeat = false,
    DateTime? updatedAt,
  }) => Document(
    id: id,
    kind: kind,
    number: number,
    status: status ?? this.status,
    issueDate: issueDate,
    dueDate: dueDate,
    currencyCode: currencyCode,
    lines: lines,
    clientId: clientId,
    clientName: clientName,
    clientAddress: clientAddress,
    clientVatNumber: clientVatNumber,
    notes: notes,
    depositPercent: depositPercent,
    discountBasisPoints: discountBasisPoints,
    sourceEstimateId: sourceEstimateId,
    paidAt: clearPaidAt ? null : paidAt ?? this.paidAt,
    payments: payments ?? this.payments,
    repeatMonths: repeatMonths ?? this.repeatMonths,
    nextRepeatOn: clearNextRepeat ? null : nextRepeatOn ?? this.nextRepeatOn,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  @override
  List<Object?> get props => [
    id,
    kind,
    number,
    status,
    issueDate,
    dueDate,
    currencyCode,
    lines,
    clientId,
    clientName,
    clientAddress,
    clientVatNumber,
    notes,
    depositPercent,
    discountBasisPoints,
    sourceEstimateId,
    paidAt,
    payments,
    repeatMonths,
    nextRepeatOn,
    createdAt,
    updatedAt,
  ];
}

/// What the editor holds before saving. `id` is null for a new document;
/// the number is given by the repository on first save.
class DocumentDraft extends Equatable {
  const new({
    required this.kind,
    required this.issueDate,
    required this.dueDate,
    required this.lines,
    this.id,
    this.clientId,
    this.notes = '',
    this.depositPercent = 0,
    this.discountBasisPoints = 0,
    this.sourceEstimateId,
  });

  static const clientRequired = 'client_required';
  static const linesRequired = 'lines_required';
  static const lineDescriptionRequired = 'line_description_required';
  static const dueBeforeIssue = 'due_before_issue';
  static const depositOutOfRange = 'deposit_out_of_range';
  static const discountOutOfRange = 'discount_out_of_range';

  final String? id;
  final DocumentKind kind;
  final String? clientId;
  final DateTime issueDate;
  final DateTime dueDate;
  final List<LineItem> lines;
  final String notes;
  final int depositPercent;

  /// Discount on the net amount, 1000 = 10 %.
  final int discountBasisPoints;
  final String? sourceEstimateId;

  bool get isNew => id == null;

  DocumentTotals get totals => DocumentTotals.of(
    lines,
    depositPercent: depositPercent,
    discountBasisPoints: discountBasisPoints,
  );

  ValidationFailure? validate() {
    final errors = <String, String>{
      if (clientId == null) 'client': clientRequired,
      if (lines.isEmpty) 'lines': linesRequired,
      if (lines.any((l) => l.description.trim().isEmpty))
        'lines': lineDescriptionRequired,
      if (dueDate.isBefore(issueDate)) 'dueDate': dueBeforeIssue,
      if (depositPercent < 0 || depositPercent > 100)
        'deposit': depositOutOfRange,
      if (discountBasisPoints < 0 || discountBasisPoints > 10000)
        'discount': discountOutOfRange,
    };
    return errors.isEmpty ? null : ValidationFailure(fieldErrors: errors);
  }

  DocumentDraft copyWith({
    String? clientId,
    DateTime? issueDate,
    DateTime? dueDate,
    List<LineItem>? lines,
    String? notes,
    int? depositPercent,
    int? discountBasisPoints,
  }) => DocumentDraft(
    id: id,
    kind: kind,
    clientId: clientId ?? this.clientId,
    issueDate: issueDate ?? this.issueDate,
    dueDate: dueDate ?? this.dueDate,
    lines: lines ?? this.lines,
    notes: notes ?? this.notes,
    depositPercent: depositPercent ?? this.depositPercent,
    discountBasisPoints: discountBasisPoints ?? this.discountBasisPoints,
    sourceEstimateId: sourceEstimateId,
  );

  @override
  List<Object?> get props => [
    id,
    kind,
    clientId,
    issueDate,
    dueDate,
    lines,
    notes,
    depositPercent,
    discountBasisPoints,
    sourceEstimateId,
  ];
}

/// `EST-2027-007`: prefix, year, then the sequence padded to three digits.
String formatDocumentNumber(DocumentKind kind, int year, int sequence) =>
    '${kind.prefix}-$year-${sequence.toString().padLeft(3, '0')}';
