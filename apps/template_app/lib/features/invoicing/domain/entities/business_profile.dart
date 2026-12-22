import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:kit_core/kit_core.dart';

import 'country_preset.dart';
import 'document.dart';
import 'document_style.dart';
import 'sepa_payment.dart';
import 'trade.dart';
import 'vat_exemption.dart';

/// The user's own business: what every document is issued by.
///
/// Holds what EU VAT rules ask an invoice to show about the seller (name,
/// address, VAT number) plus the defaults new documents start from.
class BusinessProfile extends Equatable {
  const new({
    required this.name,
    required this.countryCode,
    required this.currencyCode,
    required this.trade,
    this.address = '',
    this.email = '',
    this.phone = '',
    this.vatRegistered = false,
    this.vatNumber = '',
    this.defaultTaxRateBasisPoints = 0,
    this.paymentTermsDays = 14,
    this.estimateValidDays = 30,
    this.paymentDetails = '',
    this.logoPng,
    this.signaturePng,
    this.invoiceNotes = '',
    this.estimateNotes = '',
    this.layout = DocumentLayout.classic,
    this.accentArgb = DocumentAccents.blue,
    this.invoicePrefix = 'INV',
    this.estimatePrefix = 'EST',
    this.creditNotePrefix = 'CN',
    this.paperSize = PaperSize.a4,
    this.iban = '',
    this.bic = '',
    this.vatExemptionNote = '',
    this.withholdingBasisPoints = 0,
    this.pricesIncludeTax = false,
    this.mileageRateMinor = 0,
  });

  static const prefixMaxLength = 10;

  static const nameMaxLength = 120;

  static const nameRequired = 'name_required';
  static const nameTooLong = 'name_too_long';
  static const vatNumberRequired = 'vat_number_required';
  static const prefixInvalid = 'prefix_invalid';
  static const ibanInvalid = 'iban_invalid';
  static const bicInvalid = 'bic_invalid';
  static const withholdingInvalid = 'withholding_invalid';

  /// Letters, digits, `/` and `_`, up to [prefixMaxLength]. No `-`: it
  /// separates the prefix from the year.
  static final _prefixPattern = RegExp(r'^[A-Za-z0-9/_]{0,10}$');

  final String name;

  /// ISO 3166-1 alpha-2, e.g. `IE`.
  final String countryCode;

  /// ISO 4217, e.g. `EUR`.
  final String currencyCode;
  final Trade trade;
  final String address;
  final String email;
  final String phone;
  final bool vatRegistered;
  final String vatNumber;
  final int defaultTaxRateBasisPoints;
  final int paymentTermsDays;
  final int estimateValidDays;

  /// Bank details or a payment link, printed at the foot of invoices.
  final String paymentDetails;

  /// Shown at the top of every document. PNG, already resized.
  final Uint8List? logoPng;

  /// Printed at the end of documents. PNG with a transparent background.
  final Uint8List? signaturePng;

  /// Printed on every new invoice (e.g. "Thank you for your business").
  final String invoiceNotes;

  /// Printed on every new estimate (e.g. what the price includes).
  final String estimateNotes;
  final DocumentLayout layout;

  /// One of [DocumentAccents].
  final int accentArgb;

  /// Start of document numbers, e.g. `INV` → `INV-2027-001`. May be empty.
  final String invoicePrefix;
  final String estimatePrefix;
  final String creditNotePrefix;
  final PaperSize paperSize;

  /// Bank account for the "scan to pay" QR code. Empty = no QR.
  final String iban;

  /// Only needed outside the EEA; may be empty.
  final String bic;

  /// Own wording for the no-VAT sentence; empty uses [VatExemption].
  final String vatExemptionNote;

  /// Income tax business clients usually withhold (IRPF), 1500 = 15 %.
  /// New invoices start with it; 0 = none.
  final int withholdingBasisPoints;

  /// New documents quote prices with VAT included (selling to consumers).
  final bool pricesIncludeTax;

  /// Claimed per km (per mile in the UK and US) for trips in the
  /// business's own vehicle, in minor units. 0 = not set.
  final int mileageRateMinor;

  /// Printed on documents when the business doesn't charge VAT.
  String get vatExemptionText {
    if (vatRegistered) return '';
    final own = vatExemptionNote.trim();
    return own.isNotEmpty ? own : VatExemption.noteFor(countryCode);
  }

  String prefixFor(DocumentKind kind) => switch (kind) {
    DocumentKind.invoice => invoicePrefix,
    DocumentKind.estimate => estimatePrefix,
    DocumentKind.creditNote => creditNotePrefix,
  };

  /// The rate trips are claimed at: the business's own, else the
  /// country's usual one.
  int get tripRateMinor => mileageRateMinor > 0
      ? mileageRateMinor
      : CountryPreset.byCode(countryCode).mileageRateMinor;

  /// The rate new lines get: none unless the business charges VAT.
  int get newLineTaxRate => vatRegistered ? defaultTaxRateBasisPoints : 0;

  ValidationFailure? validate() {
    final name = this.name.trim();
    final errors = <String, String>{
      if (name.isEmpty) 'name': nameRequired,
      if (name.length > nameMaxLength) 'name': nameTooLong,
      if (vatRegistered && vatNumber.trim().isEmpty)
        'vatNumber': vatNumberRequired,
      for (final (field, prefix) in [
        ('invoicePrefix', invoicePrefix),
        ('estimatePrefix', estimatePrefix),
        ('creditNotePrefix', creditNotePrefix),
      ])
        if (!_prefixPattern.hasMatch(prefix)) field: prefixInvalid,
      if (iban.trim().isNotEmpty && !Iban.isValid(iban)) 'iban': ibanInvalid,
      if (!Bic.isValid(bic)) 'bic': bicInvalid,
      if (withholdingBasisPoints < 0 || withholdingBasisPoints > 5000)
        'withholding': withholdingInvalid,
    };
    return errors.isEmpty ? null : ValidationFailure(fieldErrors: errors);
  }

  BusinessProfile copyWith({
    String? name,
    String? countryCode,
    String? currencyCode,
    Trade? trade,
    String? address,
    String? email,
    String? phone,
    bool? vatRegistered,
    String? vatNumber,
    int? defaultTaxRateBasisPoints,
    int? paymentTermsDays,
    int? estimateValidDays,
    String? paymentDetails,
    Uint8List? logoPng,
    Uint8List? signaturePng,
    String? invoiceNotes,
    String? estimateNotes,
    DocumentLayout? layout,
    int? accentArgb,
    String? invoicePrefix,
    String? estimatePrefix,
    String? creditNotePrefix,
    PaperSize? paperSize,
    String? iban,
    String? bic,
    String? vatExemptionNote,
    int? withholdingBasisPoints,
    bool? pricesIncludeTax,
    int? mileageRateMinor,
    bool clearLogo = false,
    bool clearSignature = false,
  }) => BusinessProfile(
    name: name ?? this.name,
    countryCode: countryCode ?? this.countryCode,
    currencyCode: currencyCode ?? this.currencyCode,
    trade: trade ?? this.trade,
    address: address ?? this.address,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    vatRegistered: vatRegistered ?? this.vatRegistered,
    vatNumber: vatNumber ?? this.vatNumber,
    defaultTaxRateBasisPoints:
        defaultTaxRateBasisPoints ?? this.defaultTaxRateBasisPoints,
    paymentTermsDays: paymentTermsDays ?? this.paymentTermsDays,
    estimateValidDays: estimateValidDays ?? this.estimateValidDays,
    paymentDetails: paymentDetails ?? this.paymentDetails,
    logoPng: clearLogo ? null : logoPng ?? this.logoPng,
    signaturePng: clearSignature ? null : signaturePng ?? this.signaturePng,
    invoiceNotes: invoiceNotes ?? this.invoiceNotes,
    estimateNotes: estimateNotes ?? this.estimateNotes,
    layout: layout ?? this.layout,
    accentArgb: accentArgb ?? this.accentArgb,
    invoicePrefix: invoicePrefix ?? this.invoicePrefix,
    estimatePrefix: estimatePrefix ?? this.estimatePrefix,
    creditNotePrefix: creditNotePrefix ?? this.creditNotePrefix,
    paperSize: paperSize ?? this.paperSize,
    iban: iban ?? this.iban,
    bic: bic ?? this.bic,
    vatExemptionNote: vatExemptionNote ?? this.vatExemptionNote,
    withholdingBasisPoints:
        withholdingBasisPoints ?? this.withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax ?? this.pricesIncludeTax,
    mileageRateMinor: mileageRateMinor ?? this.mileageRateMinor,
  );

  @override
  List<Object?> get props => [
    name,
    countryCode,
    currencyCode,
    trade,
    address,
    email,
    phone,
    vatRegistered,
    vatNumber,
    defaultTaxRateBasisPoints,
    paymentTermsDays,
    estimateValidDays,
    paymentDetails,
    logoPng,
    signaturePng,
    invoiceNotes,
    estimateNotes,
    layout,
    accentArgb,
    invoicePrefix,
    estimatePrefix,
    creditNotePrefix,
    paperSize,
    iban,
    bic,
    vatExemptionNote,
    withholdingBasisPoints,
    pricesIncludeTax,
    mileageRateMinor,
  ];
}
