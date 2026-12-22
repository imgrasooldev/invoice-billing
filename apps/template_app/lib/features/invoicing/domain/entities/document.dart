import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

import 'document_totals.dart';
import 'line_item.dart';
import 'payment.dart';

enum DocumentKind {
  estimate('EST'),
  invoice('INV'),

  /// Cancels all or part of an issued invoice. EU rules forbid editing or
  /// deleting an issued invoice, so corrections are made this way.
  creditNote('CN');

  new(this.prefix);

  /// Default start of the document number: `EST-2027-001`. The business
  /// can choose its own in settings.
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
    this.withholdingBasisPoints = 0,
    this.pricesIncludeTax = false,
    this.sourceEstimateId,
    this.paidAt,
    this.payments = const [],
    this.repeatMonths = 0,
    this.nextRepeatOn,
    this.reference = '',
    this.acceptedSignaturePng,
    this.acceptedBy = '',
    this.acceptedAt,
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

  /// Income tax the client withholds, 1500 = 15 % of the net (IRPF).
  final int withholdingBasisPoints;

  /// Line prices include VAT (prices as quoted to consumers).
  final bool pricesIncludeTax;

  /// The document this one came from: the estimate of an invoice, or the
  /// invoice a credit note corrects. (Stored under its first use's name.)
  final String? sourceEstimateId;

  /// Set when the invoice is paid in full: the date of the last payment.
  final DateTime? paidAt;

  /// Money received so far, oldest first.
  final List<Payment> payments;

  /// Invoices only: a new draft copy is made every this many months
  /// (0 = never), next on [nextRepeatOn].
  final int repeatMonths;
  final DateTime? nextRepeatOn;

  /// The client's purchase-order or job number, printed on the document.
  final String reference;

  /// Estimates: the client's signature, drawn on this phone, when they
  /// accepted. With [acceptedBy] (their name) and [acceptedAt].
  final Uint8List? acceptedSignaturePng;
  final String acceptedBy;
  final DateTime? acceptedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isSigned => acceptedSignaturePng != null;

  DocumentTotals get totals => DocumentTotals.of(
    lines,
    depositPercent: depositPercent,
    discountBasisPoints: discountBasisPoints,
    withholdingBasisPoints: withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax,
  );

  bool get isInvoice => kind == DocumentKind.invoice;
  bool get isEstimate => kind == DocumentKind.estimate;
  bool get isCreditNote => kind == DocumentKind.creditNote;

  bool get repeats => repeatMonths > 0 && nextRepeatOn != null;

  /// Money received, with an invoice marked paid before payments were
  /// tracked counted as one payment on its paid date.
  List<Payment> get receipts => switch ((payments, status, paidAt)) {
    ([], DocumentStatus.paid, final DateTime on) => [
      Payment(id: id, amountMinor: totals.totalMinor, receivedOn: on),
    ],
    _ => payments,
  };

  /// Settled so far: money received plus credit notes.
  int get paidMinor => receipts.fold(0, (sum, p) => sum + p.amountMinor);

  /// Money actually received (credit notes left out).
  int get receivedMinor => receipts
      .where((p) => p.method.isMoney)
      .fold(0, (sum, p) => sum + p.amountMinor);

  /// Taken off by credit notes.
  int get creditedMinor => paidMinor - receivedMinor;

  /// Fully settled by credit notes alone: cancelled, not paid.
  bool get isCredited =>
      status == DocumentStatus.paid && receivedMinor == 0 && creditedMinor > 0;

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
    String? reference,
    Uint8List? acceptedSignaturePng,
    String? acceptedBy,
    DateTime? acceptedAt,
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
    withholdingBasisPoints: withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax,
    sourceEstimateId: sourceEstimateId,
    paidAt: clearPaidAt ? null : paidAt ?? this.paidAt,
    payments: payments ?? this.payments,
    repeatMonths: repeatMonths ?? this.repeatMonths,
    nextRepeatOn: clearNextRepeat ? null : nextRepeatOn ?? this.nextRepeatOn,
    reference: reference ?? this.reference,
    acceptedSignaturePng: acceptedSignaturePng ?? this.acceptedSignaturePng,
    acceptedBy: acceptedBy ?? this.acceptedBy,
    acceptedAt: acceptedAt ?? this.acceptedAt,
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
    withholdingBasisPoints,
    pricesIncludeTax,
    sourceEstimateId,
    paidAt,
    payments,
    repeatMonths,
    nextRepeatOn,
    reference,
    acceptedSignaturePng,
    acceptedBy,
    acceptedAt,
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
    this.withholdingBasisPoints = 0,
    this.pricesIncludeTax = false,
    this.sourceEstimateId,
    this.reference = '',
  });

  static const clientRequired = 'client_required';
  static const linesRequired = 'lines_required';
  static const lineDescriptionRequired = 'line_description_required';
  static const dueBeforeIssue = 'due_before_issue';
  static const depositOutOfRange = 'deposit_out_of_range';
  static const discountOutOfRange = 'discount_out_of_range';
  static const withholdingOutOfRange = 'withholding_out_of_range';
  static const numberAlreadyUsed = 'number_already_used';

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

  /// Income tax the client withholds, 1500 = 15 % of the net (IRPF).
  final int withholdingBasisPoints;

  /// Line prices include VAT (prices as quoted to consumers).
  final bool pricesIncludeTax;
  final String? sourceEstimateId;

  /// The client's purchase-order or job number.
  final String reference;

  bool get isNew => id == null;

  DocumentTotals get totals => DocumentTotals.of(
    lines,
    depositPercent: depositPercent,
    discountBasisPoints: discountBasisPoints,
    withholdingBasisPoints: withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax,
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
      if (withholdingBasisPoints < 0 || withholdingBasisPoints > 5000)
        'withholding': withholdingOutOfRange,
      if (lines.any(
        (l) => l.discountBasisPoints < 0 || l.discountBasisPoints > 10000,
      ))
        'lines': discountOutOfRange,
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
    int? withholdingBasisPoints,
    bool? pricesIncludeTax,
    String? reference,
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
    withholdingBasisPoints:
        withholdingBasisPoints ?? this.withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax ?? this.pricesIncludeTax,
    sourceEstimateId: sourceEstimateId,
    reference: reference ?? this.reference,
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
    withholdingBasisPoints,
    pricesIncludeTax,
    sourceEstimateId,
    reference,
  ];
}

/// `EST-2027-007`: prefix, year, then the sequence padded to three digits.
String formatDocumentNumber(String prefix, int year, int sequence) =>
    '${prefix.isEmpty ? '' : '$prefix-'}$year-'
    '${sequence.toString().padLeft(3, '0')}';
