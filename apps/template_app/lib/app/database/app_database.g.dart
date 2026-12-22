// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BusinessProfilesTable extends BusinessProfiles
    with TableInfo<$BusinessProfilesTable, BusinessProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countryCodeMeta = const VerificationMeta(
    'countryCode',
  );
  @override
  late final GeneratedColumn<String> countryCode = GeneratedColumn<String>(
    'country_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 2,
      maxTextLength: 2,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tradeMeta = const VerificationMeta('trade');
  @override
  late final GeneratedColumn<String> trade = GeneratedColumn<String>(
    'trade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vatRegisteredMeta = const VerificationMeta(
    'vatRegistered',
  );
  @override
  late final GeneratedColumn<bool> vatRegistered = GeneratedColumn<bool>(
    'vat_registered',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vat_registered" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _vatNumberMeta = const VerificationMeta(
    'vatNumber',
  );
  @override
  late final GeneratedColumn<String> vatNumber = GeneratedColumn<String>(
    'vat_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _defaultTaxRateMeta = const VerificationMeta(
    'defaultTaxRate',
  );
  @override
  late final GeneratedColumn<int> defaultTaxRate = GeneratedColumn<int>(
    'default_tax_rate',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paymentTermsDaysMeta = const VerificationMeta(
    'paymentTermsDays',
  );
  @override
  late final GeneratedColumn<int> paymentTermsDays = GeneratedColumn<int>(
    'payment_terms_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(14),
  );
  static const VerificationMeta _estimateValidDaysMeta = const VerificationMeta(
    'estimateValidDays',
  );
  @override
  late final GeneratedColumn<int> estimateValidDays = GeneratedColumn<int>(
    'estimate_valid_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _paymentDetailsMeta = const VerificationMeta(
    'paymentDetails',
  );
  @override
  late final GeneratedColumn<String> paymentDetails = GeneratedColumn<String>(
    'payment_details',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _logoPngMeta = const VerificationMeta(
    'logoPng',
  );
  @override
  late final GeneratedColumn<Uint8List> logoPng = GeneratedColumn<Uint8List>(
    'logo_png',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signaturePngMeta = const VerificationMeta(
    'signaturePng',
  );
  @override
  late final GeneratedColumn<Uint8List> signaturePng =
      GeneratedColumn<Uint8List>(
        'signature_png',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _invoiceNotesMeta = const VerificationMeta(
    'invoiceNotes',
  );
  @override
  late final GeneratedColumn<String> invoiceNotes = GeneratedColumn<String>(
    'invoice_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _estimateNotesMeta = const VerificationMeta(
    'estimateNotes',
  );
  @override
  late final GeneratedColumn<String> estimateNotes = GeneratedColumn<String>(
    'estimate_notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _layoutMeta = const VerificationMeta('layout');
  @override
  late final GeneratedColumn<String> layout = GeneratedColumn<String>(
    'layout',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('classic'),
  );
  static const VerificationMeta _accentArgbMeta = const VerificationMeta(
    'accentArgb',
  );
  @override
  late final GeneratedColumn<int> accentArgb = GeneratedColumn<int>(
    'accent_argb',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0xFF2347D6),
  );
  static const VerificationMeta _invoicePrefixMeta = const VerificationMeta(
    'invoicePrefix',
  );
  @override
  late final GeneratedColumn<String> invoicePrefix = GeneratedColumn<String>(
    'invoice_prefix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('INV'),
  );
  static const VerificationMeta _estimatePrefixMeta = const VerificationMeta(
    'estimatePrefix',
  );
  @override
  late final GeneratedColumn<String> estimatePrefix = GeneratedColumn<String>(
    'estimate_prefix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('EST'),
  );
  static const VerificationMeta _creditNotePrefixMeta = const VerificationMeta(
    'creditNotePrefix',
  );
  @override
  late final GeneratedColumn<String> creditNotePrefix = GeneratedColumn<String>(
    'credit_note_prefix',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('CN'),
  );
  static const VerificationMeta _paperSizeMeta = const VerificationMeta(
    'paperSize',
  );
  @override
  late final GeneratedColumn<String> paperSize = GeneratedColumn<String>(
    'paper_size',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('a4'),
  );
  static const VerificationMeta _ibanMeta = const VerificationMeta('iban');
  @override
  late final GeneratedColumn<String> iban = GeneratedColumn<String>(
    'iban',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bicMeta = const VerificationMeta('bic');
  @override
  late final GeneratedColumn<String> bic = GeneratedColumn<String>(
    'bic',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vatExemptionNoteMeta = const VerificationMeta(
    'vatExemptionNote',
  );
  @override
  late final GeneratedColumn<String> vatExemptionNote = GeneratedColumn<String>(
    'vat_exemption_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _withholdingBasisPointsMeta =
      const VerificationMeta('withholdingBasisPoints');
  @override
  late final GeneratedColumn<int> withholdingBasisPoints = GeneratedColumn<int>(
    'withholding_basis_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pricesIncludeTaxMeta = const VerificationMeta(
    'pricesIncludeTax',
  );
  @override
  late final GeneratedColumn<bool> pricesIncludeTax = GeneratedColumn<bool>(
    'prices_include_tax',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("prices_include_tax" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _mileageRateMinorMeta = const VerificationMeta(
    'mileageRateMinor',
  );
  @override
  late final GeneratedColumn<int> mileageRateMinor = GeneratedColumn<int>(
    'mileage_rate_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    name,
    countryCode,
    currencyCode,
    trade,
    address,
    email,
    phone,
    vatRegistered,
    vatNumber,
    defaultTaxRate,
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
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<BusinessProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('country_code')) {
      context.handle(
        _countryCodeMeta,
        countryCode.isAcceptableOrUnknown(
          data['country_code']!,
          _countryCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_countryCodeMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('trade')) {
      context.handle(
        _tradeMeta,
        trade.isAcceptableOrUnknown(data['trade']!, _tradeMeta),
      );
    } else if (isInserting) {
      context.missing(_tradeMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('vat_registered')) {
      context.handle(
        _vatRegisteredMeta,
        vatRegistered.isAcceptableOrUnknown(
          data['vat_registered']!,
          _vatRegisteredMeta,
        ),
      );
    }
    if (data.containsKey('vat_number')) {
      context.handle(
        _vatNumberMeta,
        vatNumber.isAcceptableOrUnknown(data['vat_number']!, _vatNumberMeta),
      );
    }
    if (data.containsKey('default_tax_rate')) {
      context.handle(
        _defaultTaxRateMeta,
        defaultTaxRate.isAcceptableOrUnknown(
          data['default_tax_rate']!,
          _defaultTaxRateMeta,
        ),
      );
    }
    if (data.containsKey('payment_terms_days')) {
      context.handle(
        _paymentTermsDaysMeta,
        paymentTermsDays.isAcceptableOrUnknown(
          data['payment_terms_days']!,
          _paymentTermsDaysMeta,
        ),
      );
    }
    if (data.containsKey('estimate_valid_days')) {
      context.handle(
        _estimateValidDaysMeta,
        estimateValidDays.isAcceptableOrUnknown(
          data['estimate_valid_days']!,
          _estimateValidDaysMeta,
        ),
      );
    }
    if (data.containsKey('payment_details')) {
      context.handle(
        _paymentDetailsMeta,
        paymentDetails.isAcceptableOrUnknown(
          data['payment_details']!,
          _paymentDetailsMeta,
        ),
      );
    }
    if (data.containsKey('logo_png')) {
      context.handle(
        _logoPngMeta,
        logoPng.isAcceptableOrUnknown(data['logo_png']!, _logoPngMeta),
      );
    }
    if (data.containsKey('signature_png')) {
      context.handle(
        _signaturePngMeta,
        signaturePng.isAcceptableOrUnknown(
          data['signature_png']!,
          _signaturePngMeta,
        ),
      );
    }
    if (data.containsKey('invoice_notes')) {
      context.handle(
        _invoiceNotesMeta,
        invoiceNotes.isAcceptableOrUnknown(
          data['invoice_notes']!,
          _invoiceNotesMeta,
        ),
      );
    }
    if (data.containsKey('estimate_notes')) {
      context.handle(
        _estimateNotesMeta,
        estimateNotes.isAcceptableOrUnknown(
          data['estimate_notes']!,
          _estimateNotesMeta,
        ),
      );
    }
    if (data.containsKey('layout')) {
      context.handle(
        _layoutMeta,
        layout.isAcceptableOrUnknown(data['layout']!, _layoutMeta),
      );
    }
    if (data.containsKey('accent_argb')) {
      context.handle(
        _accentArgbMeta,
        accentArgb.isAcceptableOrUnknown(data['accent_argb']!, _accentArgbMeta),
      );
    }
    if (data.containsKey('invoice_prefix')) {
      context.handle(
        _invoicePrefixMeta,
        invoicePrefix.isAcceptableOrUnknown(
          data['invoice_prefix']!,
          _invoicePrefixMeta,
        ),
      );
    }
    if (data.containsKey('estimate_prefix')) {
      context.handle(
        _estimatePrefixMeta,
        estimatePrefix.isAcceptableOrUnknown(
          data['estimate_prefix']!,
          _estimatePrefixMeta,
        ),
      );
    }
    if (data.containsKey('credit_note_prefix')) {
      context.handle(
        _creditNotePrefixMeta,
        creditNotePrefix.isAcceptableOrUnknown(
          data['credit_note_prefix']!,
          _creditNotePrefixMeta,
        ),
      );
    }
    if (data.containsKey('paper_size')) {
      context.handle(
        _paperSizeMeta,
        paperSize.isAcceptableOrUnknown(data['paper_size']!, _paperSizeMeta),
      );
    }
    if (data.containsKey('iban')) {
      context.handle(
        _ibanMeta,
        iban.isAcceptableOrUnknown(data['iban']!, _ibanMeta),
      );
    }
    if (data.containsKey('bic')) {
      context.handle(
        _bicMeta,
        bic.isAcceptableOrUnknown(data['bic']!, _bicMeta),
      );
    }
    if (data.containsKey('vat_exemption_note')) {
      context.handle(
        _vatExemptionNoteMeta,
        vatExemptionNote.isAcceptableOrUnknown(
          data['vat_exemption_note']!,
          _vatExemptionNoteMeta,
        ),
      );
    }
    if (data.containsKey('withholding_basis_points')) {
      context.handle(
        _withholdingBasisPointsMeta,
        withholdingBasisPoints.isAcceptableOrUnknown(
          data['withholding_basis_points']!,
          _withholdingBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('prices_include_tax')) {
      context.handle(
        _pricesIncludeTaxMeta,
        pricesIncludeTax.isAcceptableOrUnknown(
          data['prices_include_tax']!,
          _pricesIncludeTaxMeta,
        ),
      );
    }
    if (data.containsKey('mileage_rate_minor')) {
      context.handle(
        _mileageRateMinorMeta,
        mileageRateMinor.isAcceptableOrUnknown(
          data['mileage_rate_minor']!,
          _mileageRateMinorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      countryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_code'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      trade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trade'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      vatRegistered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vat_registered'],
      )!,
      vatNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vat_number'],
      )!,
      defaultTaxRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_tax_rate'],
      )!,
      paymentTermsDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payment_terms_days'],
      )!,
      estimateValidDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimate_valid_days'],
      )!,
      paymentDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_details'],
      )!,
      logoPng: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}logo_png'],
      ),
      signaturePng: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}signature_png'],
      ),
      invoiceNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_notes'],
      )!,
      estimateNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimate_notes'],
      )!,
      layout: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layout'],
      )!,
      accentArgb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accent_argb'],
      )!,
      invoicePrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_prefix'],
      )!,
      estimatePrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}estimate_prefix'],
      )!,
      creditNotePrefix: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credit_note_prefix'],
      )!,
      paperSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paper_size'],
      )!,
      iban: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}iban'],
      )!,
      bic: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bic'],
      )!,
      vatExemptionNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vat_exemption_note'],
      )!,
      withholdingBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withholding_basis_points'],
      )!,
      pricesIncludeTax: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}prices_include_tax'],
      )!,
      mileageRateMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mileage_rate_minor'],
      )!,
    );
  }

  @override
  $BusinessProfilesTable createAlias(String alias) {
    return $BusinessProfilesTable(attachedDatabase, alias);
  }
}

class BusinessProfileRow extends DataClass
    implements Insertable<BusinessProfileRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final String name;
  final String countryCode;
  final String currencyCode;
  final String trade;
  final String address;
  final String email;
  final String phone;
  final bool vatRegistered;
  final String vatNumber;
  final int defaultTaxRate;
  final int paymentTermsDays;
  final int estimateValidDays;
  final String paymentDetails;
  final Uint8List? logoPng;
  final Uint8List? signaturePng;
  final String invoiceNotes;
  final String estimateNotes;
  final String layout;
  final int accentArgb;
  final String invoicePrefix;
  final String estimatePrefix;
  final String creditNotePrefix;
  final String paperSize;
  final String iban;
  final String bic;
  final String vatExemptionNote;
  final int withholdingBasisPoints;
  final bool pricesIncludeTax;
  final int mileageRateMinor;
  const BusinessProfileRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.name,
    required this.countryCode,
    required this.currencyCode,
    required this.trade,
    required this.address,
    required this.email,
    required this.phone,
    required this.vatRegistered,
    required this.vatNumber,
    required this.defaultTaxRate,
    required this.paymentTermsDays,
    required this.estimateValidDays,
    required this.paymentDetails,
    this.logoPng,
    this.signaturePng,
    required this.invoiceNotes,
    required this.estimateNotes,
    required this.layout,
    required this.accentArgb,
    required this.invoicePrefix,
    required this.estimatePrefix,
    required this.creditNotePrefix,
    required this.paperSize,
    required this.iban,
    required this.bic,
    required this.vatExemptionNote,
    required this.withholdingBasisPoints,
    required this.pricesIncludeTax,
    required this.mileageRateMinor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['name'] = Variable<String>(name);
    map['country_code'] = Variable<String>(countryCode);
    map['currency_code'] = Variable<String>(currencyCode);
    map['trade'] = Variable<String>(trade);
    map['address'] = Variable<String>(address);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['vat_registered'] = Variable<bool>(vatRegistered);
    map['vat_number'] = Variable<String>(vatNumber);
    map['default_tax_rate'] = Variable<int>(defaultTaxRate);
    map['payment_terms_days'] = Variable<int>(paymentTermsDays);
    map['estimate_valid_days'] = Variable<int>(estimateValidDays);
    map['payment_details'] = Variable<String>(paymentDetails);
    if (!nullToAbsent || logoPng != null) {
      map['logo_png'] = Variable<Uint8List>(logoPng);
    }
    if (!nullToAbsent || signaturePng != null) {
      map['signature_png'] = Variable<Uint8List>(signaturePng);
    }
    map['invoice_notes'] = Variable<String>(invoiceNotes);
    map['estimate_notes'] = Variable<String>(estimateNotes);
    map['layout'] = Variable<String>(layout);
    map['accent_argb'] = Variable<int>(accentArgb);
    map['invoice_prefix'] = Variable<String>(invoicePrefix);
    map['estimate_prefix'] = Variable<String>(estimatePrefix);
    map['credit_note_prefix'] = Variable<String>(creditNotePrefix);
    map['paper_size'] = Variable<String>(paperSize);
    map['iban'] = Variable<String>(iban);
    map['bic'] = Variable<String>(bic);
    map['vat_exemption_note'] = Variable<String>(vatExemptionNote);
    map['withholding_basis_points'] = Variable<int>(withholdingBasisPoints);
    map['prices_include_tax'] = Variable<bool>(pricesIncludeTax);
    map['mileage_rate_minor'] = Variable<int>(mileageRateMinor);
    return map;
  }

  BusinessProfilesCompanion toCompanion(bool nullToAbsent) {
    return BusinessProfilesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      name: Value(name),
      countryCode: Value(countryCode),
      currencyCode: Value(currencyCode),
      trade: Value(trade),
      address: Value(address),
      email: Value(email),
      phone: Value(phone),
      vatRegistered: Value(vatRegistered),
      vatNumber: Value(vatNumber),
      defaultTaxRate: Value(defaultTaxRate),
      paymentTermsDays: Value(paymentTermsDays),
      estimateValidDays: Value(estimateValidDays),
      paymentDetails: Value(paymentDetails),
      logoPng: logoPng == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPng),
      signaturePng: signaturePng == null && nullToAbsent
          ? const Value.absent()
          : Value(signaturePng),
      invoiceNotes: Value(invoiceNotes),
      estimateNotes: Value(estimateNotes),
      layout: Value(layout),
      accentArgb: Value(accentArgb),
      invoicePrefix: Value(invoicePrefix),
      estimatePrefix: Value(estimatePrefix),
      creditNotePrefix: Value(creditNotePrefix),
      paperSize: Value(paperSize),
      iban: Value(iban),
      bic: Value(bic),
      vatExemptionNote: Value(vatExemptionNote),
      withholdingBasisPoints: Value(withholdingBasisPoints),
      pricesIncludeTax: Value(pricesIncludeTax),
      mileageRateMinor: Value(mileageRateMinor),
    );
  }

  factory BusinessProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessProfileRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      name: serializer.fromJson<String>(json['name']),
      countryCode: serializer.fromJson<String>(json['countryCode']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      trade: serializer.fromJson<String>(json['trade']),
      address: serializer.fromJson<String>(json['address']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      vatRegistered: serializer.fromJson<bool>(json['vatRegistered']),
      vatNumber: serializer.fromJson<String>(json['vatNumber']),
      defaultTaxRate: serializer.fromJson<int>(json['defaultTaxRate']),
      paymentTermsDays: serializer.fromJson<int>(json['paymentTermsDays']),
      estimateValidDays: serializer.fromJson<int>(json['estimateValidDays']),
      paymentDetails: serializer.fromJson<String>(json['paymentDetails']),
      logoPng: serializer.fromJson<Uint8List?>(json['logoPng']),
      signaturePng: serializer.fromJson<Uint8List?>(json['signaturePng']),
      invoiceNotes: serializer.fromJson<String>(json['invoiceNotes']),
      estimateNotes: serializer.fromJson<String>(json['estimateNotes']),
      layout: serializer.fromJson<String>(json['layout']),
      accentArgb: serializer.fromJson<int>(json['accentArgb']),
      invoicePrefix: serializer.fromJson<String>(json['invoicePrefix']),
      estimatePrefix: serializer.fromJson<String>(json['estimatePrefix']),
      creditNotePrefix: serializer.fromJson<String>(json['creditNotePrefix']),
      paperSize: serializer.fromJson<String>(json['paperSize']),
      iban: serializer.fromJson<String>(json['iban']),
      bic: serializer.fromJson<String>(json['bic']),
      vatExemptionNote: serializer.fromJson<String>(json['vatExemptionNote']),
      withholdingBasisPoints: serializer.fromJson<int>(
        json['withholdingBasisPoints'],
      ),
      pricesIncludeTax: serializer.fromJson<bool>(json['pricesIncludeTax']),
      mileageRateMinor: serializer.fromJson<int>(json['mileageRateMinor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'name': serializer.toJson<String>(name),
      'countryCode': serializer.toJson<String>(countryCode),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'trade': serializer.toJson<String>(trade),
      'address': serializer.toJson<String>(address),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'vatRegistered': serializer.toJson<bool>(vatRegistered),
      'vatNumber': serializer.toJson<String>(vatNumber),
      'defaultTaxRate': serializer.toJson<int>(defaultTaxRate),
      'paymentTermsDays': serializer.toJson<int>(paymentTermsDays),
      'estimateValidDays': serializer.toJson<int>(estimateValidDays),
      'paymentDetails': serializer.toJson<String>(paymentDetails),
      'logoPng': serializer.toJson<Uint8List?>(logoPng),
      'signaturePng': serializer.toJson<Uint8List?>(signaturePng),
      'invoiceNotes': serializer.toJson<String>(invoiceNotes),
      'estimateNotes': serializer.toJson<String>(estimateNotes),
      'layout': serializer.toJson<String>(layout),
      'accentArgb': serializer.toJson<int>(accentArgb),
      'invoicePrefix': serializer.toJson<String>(invoicePrefix),
      'estimatePrefix': serializer.toJson<String>(estimatePrefix),
      'creditNotePrefix': serializer.toJson<String>(creditNotePrefix),
      'paperSize': serializer.toJson<String>(paperSize),
      'iban': serializer.toJson<String>(iban),
      'bic': serializer.toJson<String>(bic),
      'vatExemptionNote': serializer.toJson<String>(vatExemptionNote),
      'withholdingBasisPoints': serializer.toJson<int>(withholdingBasisPoints),
      'pricesIncludeTax': serializer.toJson<bool>(pricesIncludeTax),
      'mileageRateMinor': serializer.toJson<int>(mileageRateMinor),
    };
  }

  BusinessProfileRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? name,
    String? countryCode,
    String? currencyCode,
    String? trade,
    String? address,
    String? email,
    String? phone,
    bool? vatRegistered,
    String? vatNumber,
    int? defaultTaxRate,
    int? paymentTermsDays,
    int? estimateValidDays,
    String? paymentDetails,
    Value<Uint8List?> logoPng = const Value.absent(),
    Value<Uint8List?> signaturePng = const Value.absent(),
    String? invoiceNotes,
    String? estimateNotes,
    String? layout,
    int? accentArgb,
    String? invoicePrefix,
    String? estimatePrefix,
    String? creditNotePrefix,
    String? paperSize,
    String? iban,
    String? bic,
    String? vatExemptionNote,
    int? withholdingBasisPoints,
    bool? pricesIncludeTax,
    int? mileageRateMinor,
  }) => BusinessProfileRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    name: name ?? this.name,
    countryCode: countryCode ?? this.countryCode,
    currencyCode: currencyCode ?? this.currencyCode,
    trade: trade ?? this.trade,
    address: address ?? this.address,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    vatRegistered: vatRegistered ?? this.vatRegistered,
    vatNumber: vatNumber ?? this.vatNumber,
    defaultTaxRate: defaultTaxRate ?? this.defaultTaxRate,
    paymentTermsDays: paymentTermsDays ?? this.paymentTermsDays,
    estimateValidDays: estimateValidDays ?? this.estimateValidDays,
    paymentDetails: paymentDetails ?? this.paymentDetails,
    logoPng: logoPng.present ? logoPng.value : this.logoPng,
    signaturePng: signaturePng.present ? signaturePng.value : this.signaturePng,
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
  BusinessProfileRow copyWithCompanion(BusinessProfilesCompanion data) {
    return BusinessProfileRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      name: data.name.present ? data.name.value : this.name,
      countryCode: data.countryCode.present
          ? data.countryCode.value
          : this.countryCode,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      trade: data.trade.present ? data.trade.value : this.trade,
      address: data.address.present ? data.address.value : this.address,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      vatRegistered: data.vatRegistered.present
          ? data.vatRegistered.value
          : this.vatRegistered,
      vatNumber: data.vatNumber.present ? data.vatNumber.value : this.vatNumber,
      defaultTaxRate: data.defaultTaxRate.present
          ? data.defaultTaxRate.value
          : this.defaultTaxRate,
      paymentTermsDays: data.paymentTermsDays.present
          ? data.paymentTermsDays.value
          : this.paymentTermsDays,
      estimateValidDays: data.estimateValidDays.present
          ? data.estimateValidDays.value
          : this.estimateValidDays,
      paymentDetails: data.paymentDetails.present
          ? data.paymentDetails.value
          : this.paymentDetails,
      logoPng: data.logoPng.present ? data.logoPng.value : this.logoPng,
      signaturePng: data.signaturePng.present
          ? data.signaturePng.value
          : this.signaturePng,
      invoiceNotes: data.invoiceNotes.present
          ? data.invoiceNotes.value
          : this.invoiceNotes,
      estimateNotes: data.estimateNotes.present
          ? data.estimateNotes.value
          : this.estimateNotes,
      layout: data.layout.present ? data.layout.value : this.layout,
      accentArgb: data.accentArgb.present
          ? data.accentArgb.value
          : this.accentArgb,
      invoicePrefix: data.invoicePrefix.present
          ? data.invoicePrefix.value
          : this.invoicePrefix,
      estimatePrefix: data.estimatePrefix.present
          ? data.estimatePrefix.value
          : this.estimatePrefix,
      creditNotePrefix: data.creditNotePrefix.present
          ? data.creditNotePrefix.value
          : this.creditNotePrefix,
      paperSize: data.paperSize.present ? data.paperSize.value : this.paperSize,
      iban: data.iban.present ? data.iban.value : this.iban,
      bic: data.bic.present ? data.bic.value : this.bic,
      vatExemptionNote: data.vatExemptionNote.present
          ? data.vatExemptionNote.value
          : this.vatExemptionNote,
      withholdingBasisPoints: data.withholdingBasisPoints.present
          ? data.withholdingBasisPoints.value
          : this.withholdingBasisPoints,
      pricesIncludeTax: data.pricesIncludeTax.present
          ? data.pricesIncludeTax.value
          : this.pricesIncludeTax,
      mileageRateMinor: data.mileageRateMinor.present
          ? data.mileageRateMinor.value
          : this.mileageRateMinor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfileRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('countryCode: $countryCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('trade: $trade, ')
          ..write('address: $address, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('vatRegistered: $vatRegistered, ')
          ..write('vatNumber: $vatNumber, ')
          ..write('defaultTaxRate: $defaultTaxRate, ')
          ..write('paymentTermsDays: $paymentTermsDays, ')
          ..write('estimateValidDays: $estimateValidDays, ')
          ..write('paymentDetails: $paymentDetails, ')
          ..write('logoPng: $logoPng, ')
          ..write('signaturePng: $signaturePng, ')
          ..write('invoiceNotes: $invoiceNotes, ')
          ..write('estimateNotes: $estimateNotes, ')
          ..write('layout: $layout, ')
          ..write('accentArgb: $accentArgb, ')
          ..write('invoicePrefix: $invoicePrefix, ')
          ..write('estimatePrefix: $estimatePrefix, ')
          ..write('creditNotePrefix: $creditNotePrefix, ')
          ..write('paperSize: $paperSize, ')
          ..write('iban: $iban, ')
          ..write('bic: $bic, ')
          ..write('vatExemptionNote: $vatExemptionNote, ')
          ..write('withholdingBasisPoints: $withholdingBasisPoints, ')
          ..write('pricesIncludeTax: $pricesIncludeTax, ')
          ..write('mileageRateMinor: $mileageRateMinor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    name,
    countryCode,
    currencyCode,
    trade,
    address,
    email,
    phone,
    vatRegistered,
    vatNumber,
    defaultTaxRate,
    paymentTermsDays,
    estimateValidDays,
    paymentDetails,
    $driftBlobEquality.hash(logoPng),
    $driftBlobEquality.hash(signaturePng),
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
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessProfileRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.name == this.name &&
          other.countryCode == this.countryCode &&
          other.currencyCode == this.currencyCode &&
          other.trade == this.trade &&
          other.address == this.address &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.vatRegistered == this.vatRegistered &&
          other.vatNumber == this.vatNumber &&
          other.defaultTaxRate == this.defaultTaxRate &&
          other.paymentTermsDays == this.paymentTermsDays &&
          other.estimateValidDays == this.estimateValidDays &&
          other.paymentDetails == this.paymentDetails &&
          $driftBlobEquality.equals(other.logoPng, this.logoPng) &&
          $driftBlobEquality.equals(other.signaturePng, this.signaturePng) &&
          other.invoiceNotes == this.invoiceNotes &&
          other.estimateNotes == this.estimateNotes &&
          other.layout == this.layout &&
          other.accentArgb == this.accentArgb &&
          other.invoicePrefix == this.invoicePrefix &&
          other.estimatePrefix == this.estimatePrefix &&
          other.creditNotePrefix == this.creditNotePrefix &&
          other.paperSize == this.paperSize &&
          other.iban == this.iban &&
          other.bic == this.bic &&
          other.vatExemptionNote == this.vatExemptionNote &&
          other.withholdingBasisPoints == this.withholdingBasisPoints &&
          other.pricesIncludeTax == this.pricesIncludeTax &&
          other.mileageRateMinor == this.mileageRateMinor);
}

class BusinessProfilesCompanion extends UpdateCompanion<BusinessProfileRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> name;
  final Value<String> countryCode;
  final Value<String> currencyCode;
  final Value<String> trade;
  final Value<String> address;
  final Value<String> email;
  final Value<String> phone;
  final Value<bool> vatRegistered;
  final Value<String> vatNumber;
  final Value<int> defaultTaxRate;
  final Value<int> paymentTermsDays;
  final Value<int> estimateValidDays;
  final Value<String> paymentDetails;
  final Value<Uint8List?> logoPng;
  final Value<Uint8List?> signaturePng;
  final Value<String> invoiceNotes;
  final Value<String> estimateNotes;
  final Value<String> layout;
  final Value<int> accentArgb;
  final Value<String> invoicePrefix;
  final Value<String> estimatePrefix;
  final Value<String> creditNotePrefix;
  final Value<String> paperSize;
  final Value<String> iban;
  final Value<String> bic;
  final Value<String> vatExemptionNote;
  final Value<int> withholdingBasisPoints;
  final Value<bool> pricesIncludeTax;
  final Value<int> mileageRateMinor;
  final Value<int> rowid;
  const BusinessProfilesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.name = const Value.absent(),
    this.countryCode = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.trade = const Value.absent(),
    this.address = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.vatRegistered = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.defaultTaxRate = const Value.absent(),
    this.paymentTermsDays = const Value.absent(),
    this.estimateValidDays = const Value.absent(),
    this.paymentDetails = const Value.absent(),
    this.logoPng = const Value.absent(),
    this.signaturePng = const Value.absent(),
    this.invoiceNotes = const Value.absent(),
    this.estimateNotes = const Value.absent(),
    this.layout = const Value.absent(),
    this.accentArgb = const Value.absent(),
    this.invoicePrefix = const Value.absent(),
    this.estimatePrefix = const Value.absent(),
    this.creditNotePrefix = const Value.absent(),
    this.paperSize = const Value.absent(),
    this.iban = const Value.absent(),
    this.bic = const Value.absent(),
    this.vatExemptionNote = const Value.absent(),
    this.withholdingBasisPoints = const Value.absent(),
    this.pricesIncludeTax = const Value.absent(),
    this.mileageRateMinor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BusinessProfilesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String name,
    required String countryCode,
    required String currencyCode,
    required String trade,
    this.address = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.vatRegistered = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.defaultTaxRate = const Value.absent(),
    this.paymentTermsDays = const Value.absent(),
    this.estimateValidDays = const Value.absent(),
    this.paymentDetails = const Value.absent(),
    this.logoPng = const Value.absent(),
    this.signaturePng = const Value.absent(),
    this.invoiceNotes = const Value.absent(),
    this.estimateNotes = const Value.absent(),
    this.layout = const Value.absent(),
    this.accentArgb = const Value.absent(),
    this.invoicePrefix = const Value.absent(),
    this.estimatePrefix = const Value.absent(),
    this.creditNotePrefix = const Value.absent(),
    this.paperSize = const Value.absent(),
    this.iban = const Value.absent(),
    this.bic = const Value.absent(),
    this.vatExemptionNote = const Value.absent(),
    this.withholdingBasisPoints = const Value.absent(),
    this.pricesIncludeTax = const Value.absent(),
    this.mileageRateMinor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       countryCode = Value(countryCode),
       currencyCode = Value(currencyCode),
       trade = Value(trade);
  static Insertable<BusinessProfileRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? name,
    Expression<String>? countryCode,
    Expression<String>? currencyCode,
    Expression<String>? trade,
    Expression<String>? address,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<bool>? vatRegistered,
    Expression<String>? vatNumber,
    Expression<int>? defaultTaxRate,
    Expression<int>? paymentTermsDays,
    Expression<int>? estimateValidDays,
    Expression<String>? paymentDetails,
    Expression<Uint8List>? logoPng,
    Expression<Uint8List>? signaturePng,
    Expression<String>? invoiceNotes,
    Expression<String>? estimateNotes,
    Expression<String>? layout,
    Expression<int>? accentArgb,
    Expression<String>? invoicePrefix,
    Expression<String>? estimatePrefix,
    Expression<String>? creditNotePrefix,
    Expression<String>? paperSize,
    Expression<String>? iban,
    Expression<String>? bic,
    Expression<String>? vatExemptionNote,
    Expression<int>? withholdingBasisPoints,
    Expression<bool>? pricesIncludeTax,
    Expression<int>? mileageRateMinor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (name != null) 'name': name,
      if (countryCode != null) 'country_code': countryCode,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (trade != null) 'trade': trade,
      if (address != null) 'address': address,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (vatRegistered != null) 'vat_registered': vatRegistered,
      if (vatNumber != null) 'vat_number': vatNumber,
      if (defaultTaxRate != null) 'default_tax_rate': defaultTaxRate,
      if (paymentTermsDays != null) 'payment_terms_days': paymentTermsDays,
      if (estimateValidDays != null) 'estimate_valid_days': estimateValidDays,
      if (paymentDetails != null) 'payment_details': paymentDetails,
      if (logoPng != null) 'logo_png': logoPng,
      if (signaturePng != null) 'signature_png': signaturePng,
      if (invoiceNotes != null) 'invoice_notes': invoiceNotes,
      if (estimateNotes != null) 'estimate_notes': estimateNotes,
      if (layout != null) 'layout': layout,
      if (accentArgb != null) 'accent_argb': accentArgb,
      if (invoicePrefix != null) 'invoice_prefix': invoicePrefix,
      if (estimatePrefix != null) 'estimate_prefix': estimatePrefix,
      if (creditNotePrefix != null) 'credit_note_prefix': creditNotePrefix,
      if (paperSize != null) 'paper_size': paperSize,
      if (iban != null) 'iban': iban,
      if (bic != null) 'bic': bic,
      if (vatExemptionNote != null) 'vat_exemption_note': vatExemptionNote,
      if (withholdingBasisPoints != null)
        'withholding_basis_points': withholdingBasisPoints,
      if (pricesIncludeTax != null) 'prices_include_tax': pricesIncludeTax,
      if (mileageRateMinor != null) 'mileage_rate_minor': mileageRateMinor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BusinessProfilesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? name,
    Value<String>? countryCode,
    Value<String>? currencyCode,
    Value<String>? trade,
    Value<String>? address,
    Value<String>? email,
    Value<String>? phone,
    Value<bool>? vatRegistered,
    Value<String>? vatNumber,
    Value<int>? defaultTaxRate,
    Value<int>? paymentTermsDays,
    Value<int>? estimateValidDays,
    Value<String>? paymentDetails,
    Value<Uint8List?>? logoPng,
    Value<Uint8List?>? signaturePng,
    Value<String>? invoiceNotes,
    Value<String>? estimateNotes,
    Value<String>? layout,
    Value<int>? accentArgb,
    Value<String>? invoicePrefix,
    Value<String>? estimatePrefix,
    Value<String>? creditNotePrefix,
    Value<String>? paperSize,
    Value<String>? iban,
    Value<String>? bic,
    Value<String>? vatExemptionNote,
    Value<int>? withholdingBasisPoints,
    Value<bool>? pricesIncludeTax,
    Value<int>? mileageRateMinor,
    Value<int>? rowid,
  }) {
    return BusinessProfilesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      name: name ?? this.name,
      countryCode: countryCode ?? this.countryCode,
      currencyCode: currencyCode ?? this.currencyCode,
      trade: trade ?? this.trade,
      address: address ?? this.address,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      vatRegistered: vatRegistered ?? this.vatRegistered,
      vatNumber: vatNumber ?? this.vatNumber,
      defaultTaxRate: defaultTaxRate ?? this.defaultTaxRate,
      paymentTermsDays: paymentTermsDays ?? this.paymentTermsDays,
      estimateValidDays: estimateValidDays ?? this.estimateValidDays,
      paymentDetails: paymentDetails ?? this.paymentDetails,
      logoPng: logoPng ?? this.logoPng,
      signaturePng: signaturePng ?? this.signaturePng,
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
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (countryCode.present) {
      map['country_code'] = Variable<String>(countryCode.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (trade.present) {
      map['trade'] = Variable<String>(trade.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (vatRegistered.present) {
      map['vat_registered'] = Variable<bool>(vatRegistered.value);
    }
    if (vatNumber.present) {
      map['vat_number'] = Variable<String>(vatNumber.value);
    }
    if (defaultTaxRate.present) {
      map['default_tax_rate'] = Variable<int>(defaultTaxRate.value);
    }
    if (paymentTermsDays.present) {
      map['payment_terms_days'] = Variable<int>(paymentTermsDays.value);
    }
    if (estimateValidDays.present) {
      map['estimate_valid_days'] = Variable<int>(estimateValidDays.value);
    }
    if (paymentDetails.present) {
      map['payment_details'] = Variable<String>(paymentDetails.value);
    }
    if (logoPng.present) {
      map['logo_png'] = Variable<Uint8List>(logoPng.value);
    }
    if (signaturePng.present) {
      map['signature_png'] = Variable<Uint8List>(signaturePng.value);
    }
    if (invoiceNotes.present) {
      map['invoice_notes'] = Variable<String>(invoiceNotes.value);
    }
    if (estimateNotes.present) {
      map['estimate_notes'] = Variable<String>(estimateNotes.value);
    }
    if (layout.present) {
      map['layout'] = Variable<String>(layout.value);
    }
    if (accentArgb.present) {
      map['accent_argb'] = Variable<int>(accentArgb.value);
    }
    if (invoicePrefix.present) {
      map['invoice_prefix'] = Variable<String>(invoicePrefix.value);
    }
    if (estimatePrefix.present) {
      map['estimate_prefix'] = Variable<String>(estimatePrefix.value);
    }
    if (creditNotePrefix.present) {
      map['credit_note_prefix'] = Variable<String>(creditNotePrefix.value);
    }
    if (paperSize.present) {
      map['paper_size'] = Variable<String>(paperSize.value);
    }
    if (iban.present) {
      map['iban'] = Variable<String>(iban.value);
    }
    if (bic.present) {
      map['bic'] = Variable<String>(bic.value);
    }
    if (vatExemptionNote.present) {
      map['vat_exemption_note'] = Variable<String>(vatExemptionNote.value);
    }
    if (withholdingBasisPoints.present) {
      map['withholding_basis_points'] = Variable<int>(
        withholdingBasisPoints.value,
      );
    }
    if (pricesIncludeTax.present) {
      map['prices_include_tax'] = Variable<bool>(pricesIncludeTax.value);
    }
    if (mileageRateMinor.present) {
      map['mileage_rate_minor'] = Variable<int>(mileageRateMinor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessProfilesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('countryCode: $countryCode, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('trade: $trade, ')
          ..write('address: $address, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('vatRegistered: $vatRegistered, ')
          ..write('vatNumber: $vatNumber, ')
          ..write('defaultTaxRate: $defaultTaxRate, ')
          ..write('paymentTermsDays: $paymentTermsDays, ')
          ..write('estimateValidDays: $estimateValidDays, ')
          ..write('paymentDetails: $paymentDetails, ')
          ..write('logoPng: $logoPng, ')
          ..write('signaturePng: $signaturePng, ')
          ..write('invoiceNotes: $invoiceNotes, ')
          ..write('estimateNotes: $estimateNotes, ')
          ..write('layout: $layout, ')
          ..write('accentArgb: $accentArgb, ')
          ..write('invoicePrefix: $invoicePrefix, ')
          ..write('estimatePrefix: $estimatePrefix, ')
          ..write('creditNotePrefix: $creditNotePrefix, ')
          ..write('paperSize: $paperSize, ')
          ..write('iban: $iban, ')
          ..write('bic: $bic, ')
          ..write('vatExemptionNote: $vatExemptionNote, ')
          ..write('withholdingBasisPoints: $withholdingBasisPoints, ')
          ..write('pricesIncludeTax: $pricesIncludeTax, ')
          ..write('mileageRateMinor: $mileageRateMinor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientsTable extends Clients with TableInfo<$ClientsTable, ClientRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 120),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vatNumberMeta = const VerificationMeta(
    'vatNumber',
  );
  @override
  late final GeneratedColumn<String> vatNumber = GeneratedColumn<String>(
    'vat_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    name,
    email,
    phone,
    address,
    vatNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClientRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('vat_number')) {
      context.handle(
        _vatNumberMeta,
        vatNumber.isAcceptableOrUnknown(data['vat_number']!, _vatNumberMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClientRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClientRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      vatNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vat_number'],
      )!,
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }
}

class ClientRow extends DataClass implements Insertable<ClientRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String vatNumber;
  const ClientRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.vatNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['name'] = Variable<String>(name);
    map['email'] = Variable<String>(email);
    map['phone'] = Variable<String>(phone);
    map['address'] = Variable<String>(address);
    map['vat_number'] = Variable<String>(vatNumber);
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      name: Value(name),
      email: Value(email),
      phone: Value(phone),
      address: Value(address),
      vatNumber: Value(vatNumber),
    );
  }

  factory ClientRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClientRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String>(json['email']),
      phone: serializer.fromJson<String>(json['phone']),
      address: serializer.fromJson<String>(json['address']),
      vatNumber: serializer.fromJson<String>(json['vatNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String>(email),
      'phone': serializer.toJson<String>(phone),
      'address': serializer.toJson<String>(address),
      'vatNumber': serializer.toJson<String>(vatNumber),
    };
  }

  ClientRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? name,
    String? email,
    String? phone,
    String? address,
    String? vatNumber,
  }) => ClientRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    vatNumber: vatNumber ?? this.vatNumber,
  );
  ClientRow copyWithCompanion(ClientsCompanion data) {
    return ClientRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      vatNumber: data.vatNumber.present ? data.vatNumber.value : this.vatNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClientRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('vatNumber: $vatNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    name,
    email,
    phone,
    address,
    vatNumber,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClientRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.name == this.name &&
          other.email == this.email &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.vatNumber == this.vatNumber);
}

class ClientsCompanion extends UpdateCompanion<ClientRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> name;
  final Value<String> email;
  final Value<String> phone;
  final Value<String> address;
  final Value<String> vatNumber;
  final Value<int> rowid;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String name,
    this.email = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.vatNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name);
  static Insertable<ClientRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? name,
    Expression<String>? email,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? vatNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (vatNumber != null) 'vat_number': vatNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? name,
    Value<String>? email,
    Value<String>? phone,
    Value<String>? address,
    Value<String>? vatNumber,
    Value<int>? rowid,
  }) {
    return ClientsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      vatNumber: vatNumber ?? this.vatNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (vatNumber.present) {
      map['vat_number'] = Variable<String>(vatNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('vatNumber: $vatNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentsTable extends Documents
    with TableInfo<$DocumentsTable, DocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _numberMeta = const VerificationMeta('number');
  @override
  late final GeneratedColumn<String> number = GeneratedColumn<String>(
    'number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issueDateMeta = const VerificationMeta(
    'issueDate',
  );
  @override
  late final GeneratedColumn<DateTime> issueDate = GeneratedColumn<DateTime>(
    'issue_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linesJsonMeta = const VerificationMeta(
    'linesJson',
  );
  @override
  late final GeneratedColumn<String> linesJson = GeneratedColumn<String>(
    'lines_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientNameMeta = const VerificationMeta(
    'clientName',
  );
  @override
  late final GeneratedColumn<String> clientName = GeneratedColumn<String>(
    'client_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clientAddressMeta = const VerificationMeta(
    'clientAddress',
  );
  @override
  late final GeneratedColumn<String> clientAddress = GeneratedColumn<String>(
    'client_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _clientVatNumberMeta = const VerificationMeta(
    'clientVatNumber',
  );
  @override
  late final GeneratedColumn<String> clientVatNumber = GeneratedColumn<String>(
    'client_vat_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _depositPercentMeta = const VerificationMeta(
    'depositPercent',
  );
  @override
  late final GeneratedColumn<int> depositPercent = GeneratedColumn<int>(
    'deposit_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountBasisPointsMeta =
      const VerificationMeta('discountBasisPoints');
  @override
  late final GeneratedColumn<int> discountBasisPoints = GeneratedColumn<int>(
    'discount_basis_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _withholdingBasisPointsMeta =
      const VerificationMeta('withholdingBasisPoints');
  @override
  late final GeneratedColumn<int> withholdingBasisPoints = GeneratedColumn<int>(
    'withholding_basis_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pricesIncludeTaxMeta = const VerificationMeta(
    'pricesIncludeTax',
  );
  @override
  late final GeneratedColumn<bool> pricesIncludeTax = GeneratedColumn<bool>(
    'prices_include_tax',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("prices_include_tax" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sourceEstimateIdMeta = const VerificationMeta(
    'sourceEstimateId',
  );
  @override
  late final GeneratedColumn<String> sourceEstimateId = GeneratedColumn<String>(
    'source_estimate_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentsJsonMeta = const VerificationMeta(
    'paymentsJson',
  );
  @override
  late final GeneratedColumn<String> paymentsJson = GeneratedColumn<String>(
    'payments_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _repeatMonthsMeta = const VerificationMeta(
    'repeatMonths',
  );
  @override
  late final GeneratedColumn<int> repeatMonths = GeneratedColumn<int>(
    'repeat_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _nextRepeatOnMeta = const VerificationMeta(
    'nextRepeatOn',
  );
  @override
  late final GeneratedColumn<DateTime> nextRepeatOn = GeneratedColumn<DateTime>(
    'next_repeat_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _acceptedSignaturePngMeta =
      const VerificationMeta('acceptedSignaturePng');
  @override
  late final GeneratedColumn<Uint8List> acceptedSignaturePng =
      GeneratedColumn<Uint8List>(
        'accepted_signature_png',
        aliasedName,
        true,
        type: DriftSqlType.blob,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _acceptedByMeta = const VerificationMeta(
    'acceptedBy',
  );
  @override
  late final GeneratedColumn<String> acceptedBy = GeneratedColumn<String>(
    'accepted_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _acceptedAtMeta = const VerificationMeta(
    'acceptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> acceptedAt = GeneratedColumn<DateTime>(
    'accepted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    kind,
    number,
    status,
    issueDate,
    dueDate,
    currencyCode,
    linesJson,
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
    paymentsJson,
    repeatMonths,
    nextRepeatOn,
    reference,
    acceptedSignaturePng,
    acceptedBy,
    acceptedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('number')) {
      context.handle(
        _numberMeta,
        number.isAcceptableOrUnknown(data['number']!, _numberMeta),
      );
    } else if (isInserting) {
      context.missing(_numberMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('issue_date')) {
      context.handle(
        _issueDateMeta,
        issueDate.isAcceptableOrUnknown(data['issue_date']!, _issueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_issueDateMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('lines_json')) {
      context.handle(
        _linesJsonMeta,
        linesJson.isAcceptableOrUnknown(data['lines_json']!, _linesJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_linesJsonMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    }
    if (data.containsKey('client_name')) {
      context.handle(
        _clientNameMeta,
        clientName.isAcceptableOrUnknown(data['client_name']!, _clientNameMeta),
      );
    }
    if (data.containsKey('client_address')) {
      context.handle(
        _clientAddressMeta,
        clientAddress.isAcceptableOrUnknown(
          data['client_address']!,
          _clientAddressMeta,
        ),
      );
    }
    if (data.containsKey('client_vat_number')) {
      context.handle(
        _clientVatNumberMeta,
        clientVatNumber.isAcceptableOrUnknown(
          data['client_vat_number']!,
          _clientVatNumberMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('deposit_percent')) {
      context.handle(
        _depositPercentMeta,
        depositPercent.isAcceptableOrUnknown(
          data['deposit_percent']!,
          _depositPercentMeta,
        ),
      );
    }
    if (data.containsKey('discount_basis_points')) {
      context.handle(
        _discountBasisPointsMeta,
        discountBasisPoints.isAcceptableOrUnknown(
          data['discount_basis_points']!,
          _discountBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('withholding_basis_points')) {
      context.handle(
        _withholdingBasisPointsMeta,
        withholdingBasisPoints.isAcceptableOrUnknown(
          data['withholding_basis_points']!,
          _withholdingBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('prices_include_tax')) {
      context.handle(
        _pricesIncludeTaxMeta,
        pricesIncludeTax.isAcceptableOrUnknown(
          data['prices_include_tax']!,
          _pricesIncludeTaxMeta,
        ),
      );
    }
    if (data.containsKey('source_estimate_id')) {
      context.handle(
        _sourceEstimateIdMeta,
        sourceEstimateId.isAcceptableOrUnknown(
          data['source_estimate_id']!,
          _sourceEstimateIdMeta,
        ),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    if (data.containsKey('payments_json')) {
      context.handle(
        _paymentsJsonMeta,
        paymentsJson.isAcceptableOrUnknown(
          data['payments_json']!,
          _paymentsJsonMeta,
        ),
      );
    }
    if (data.containsKey('repeat_months')) {
      context.handle(
        _repeatMonthsMeta,
        repeatMonths.isAcceptableOrUnknown(
          data['repeat_months']!,
          _repeatMonthsMeta,
        ),
      );
    }
    if (data.containsKey('next_repeat_on')) {
      context.handle(
        _nextRepeatOnMeta,
        nextRepeatOn.isAcceptableOrUnknown(
          data['next_repeat_on']!,
          _nextRepeatOnMeta,
        ),
      );
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('accepted_signature_png')) {
      context.handle(
        _acceptedSignaturePngMeta,
        acceptedSignaturePng.isAcceptableOrUnknown(
          data['accepted_signature_png']!,
          _acceptedSignaturePngMeta,
        ),
      );
    }
    if (data.containsKey('accepted_by')) {
      context.handle(
        _acceptedByMeta,
        acceptedBy.isAcceptableOrUnknown(data['accepted_by']!, _acceptedByMeta),
      );
    }
    if (data.containsKey('accepted_at')) {
      context.handle(
        _acceptedAtMeta,
        acceptedAt.isAcceptableOrUnknown(data['accepted_at']!, _acceptedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      number: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}number'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      issueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issue_date'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_date'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      linesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lines_json'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      ),
      clientName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_name'],
      )!,
      clientAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_address'],
      )!,
      clientVatNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_vat_number'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      depositPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deposit_percent'],
      )!,
      discountBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_basis_points'],
      )!,
      withholdingBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}withholding_basis_points'],
      )!,
      pricesIncludeTax: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}prices_include_tax'],
      )!,
      sourceEstimateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_estimate_id'],
      ),
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      ),
      paymentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payments_json'],
      )!,
      repeatMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_months'],
      )!,
      nextRepeatOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_repeat_on'],
      ),
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      acceptedSignaturePng: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}accepted_signature_png'],
      ),
      acceptedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accepted_by'],
      )!,
      acceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}accepted_at'],
      ),
    );
  }

  @override
  $DocumentsTable createAlias(String alias) {
    return $DocumentsTable(attachedDatabase, alias);
  }
}

class DocumentRow extends DataClass implements Insertable<DocumentRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final String kind;
  final String number;
  final String status;
  final DateTime issueDate;
  final DateTime dueDate;
  final String currencyCode;
  final String linesJson;
  final String? clientId;
  final String clientName;
  final String clientAddress;
  final String clientVatNumber;
  final String notes;
  final int depositPercent;
  final int discountBasisPoints;
  final int withholdingBasisPoints;
  final bool pricesIncludeTax;
  final String? sourceEstimateId;
  final DateTime? paidAt;
  final String paymentsJson;
  final int repeatMonths;
  final DateTime? nextRepeatOn;
  final String reference;
  final Uint8List? acceptedSignaturePng;
  final String acceptedBy;
  final DateTime? acceptedAt;
  const DocumentRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.kind,
    required this.number,
    required this.status,
    required this.issueDate,
    required this.dueDate,
    required this.currencyCode,
    required this.linesJson,
    this.clientId,
    required this.clientName,
    required this.clientAddress,
    required this.clientVatNumber,
    required this.notes,
    required this.depositPercent,
    required this.discountBasisPoints,
    required this.withholdingBasisPoints,
    required this.pricesIncludeTax,
    this.sourceEstimateId,
    this.paidAt,
    required this.paymentsJson,
    required this.repeatMonths,
    this.nextRepeatOn,
    required this.reference,
    this.acceptedSignaturePng,
    required this.acceptedBy,
    this.acceptedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['kind'] = Variable<String>(kind);
    map['number'] = Variable<String>(number);
    map['status'] = Variable<String>(status);
    map['issue_date'] = Variable<DateTime>(issueDate);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['currency_code'] = Variable<String>(currencyCode);
    map['lines_json'] = Variable<String>(linesJson);
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<String>(clientId);
    }
    map['client_name'] = Variable<String>(clientName);
    map['client_address'] = Variable<String>(clientAddress);
    map['client_vat_number'] = Variable<String>(clientVatNumber);
    map['notes'] = Variable<String>(notes);
    map['deposit_percent'] = Variable<int>(depositPercent);
    map['discount_basis_points'] = Variable<int>(discountBasisPoints);
    map['withholding_basis_points'] = Variable<int>(withholdingBasisPoints);
    map['prices_include_tax'] = Variable<bool>(pricesIncludeTax);
    if (!nullToAbsent || sourceEstimateId != null) {
      map['source_estimate_id'] = Variable<String>(sourceEstimateId);
    }
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<DateTime>(paidAt);
    }
    map['payments_json'] = Variable<String>(paymentsJson);
    map['repeat_months'] = Variable<int>(repeatMonths);
    if (!nullToAbsent || nextRepeatOn != null) {
      map['next_repeat_on'] = Variable<DateTime>(nextRepeatOn);
    }
    map['reference'] = Variable<String>(reference);
    if (!nullToAbsent || acceptedSignaturePng != null) {
      map['accepted_signature_png'] = Variable<Uint8List>(acceptedSignaturePng);
    }
    map['accepted_by'] = Variable<String>(acceptedBy);
    if (!nullToAbsent || acceptedAt != null) {
      map['accepted_at'] = Variable<DateTime>(acceptedAt);
    }
    return map;
  }

  DocumentsCompanion toCompanion(bool nullToAbsent) {
    return DocumentsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      kind: Value(kind),
      number: Value(number),
      status: Value(status),
      issueDate: Value(issueDate),
      dueDate: Value(dueDate),
      currencyCode: Value(currencyCode),
      linesJson: Value(linesJson),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
      clientName: Value(clientName),
      clientAddress: Value(clientAddress),
      clientVatNumber: Value(clientVatNumber),
      notes: Value(notes),
      depositPercent: Value(depositPercent),
      discountBasisPoints: Value(discountBasisPoints),
      withholdingBasisPoints: Value(withholdingBasisPoints),
      pricesIncludeTax: Value(pricesIncludeTax),
      sourceEstimateId: sourceEstimateId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceEstimateId),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
      paymentsJson: Value(paymentsJson),
      repeatMonths: Value(repeatMonths),
      nextRepeatOn: nextRepeatOn == null && nullToAbsent
          ? const Value.absent()
          : Value(nextRepeatOn),
      reference: Value(reference),
      acceptedSignaturePng: acceptedSignaturePng == null && nullToAbsent
          ? const Value.absent()
          : Value(acceptedSignaturePng),
      acceptedBy: Value(acceptedBy),
      acceptedAt: acceptedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(acceptedAt),
    );
  }

  factory DocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      kind: serializer.fromJson<String>(json['kind']),
      number: serializer.fromJson<String>(json['number']),
      status: serializer.fromJson<String>(json['status']),
      issueDate: serializer.fromJson<DateTime>(json['issueDate']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      linesJson: serializer.fromJson<String>(json['linesJson']),
      clientId: serializer.fromJson<String?>(json['clientId']),
      clientName: serializer.fromJson<String>(json['clientName']),
      clientAddress: serializer.fromJson<String>(json['clientAddress']),
      clientVatNumber: serializer.fromJson<String>(json['clientVatNumber']),
      notes: serializer.fromJson<String>(json['notes']),
      depositPercent: serializer.fromJson<int>(json['depositPercent']),
      discountBasisPoints: serializer.fromJson<int>(
        json['discountBasisPoints'],
      ),
      withholdingBasisPoints: serializer.fromJson<int>(
        json['withholdingBasisPoints'],
      ),
      pricesIncludeTax: serializer.fromJson<bool>(json['pricesIncludeTax']),
      sourceEstimateId: serializer.fromJson<String?>(json['sourceEstimateId']),
      paidAt: serializer.fromJson<DateTime?>(json['paidAt']),
      paymentsJson: serializer.fromJson<String>(json['paymentsJson']),
      repeatMonths: serializer.fromJson<int>(json['repeatMonths']),
      nextRepeatOn: serializer.fromJson<DateTime?>(json['nextRepeatOn']),
      reference: serializer.fromJson<String>(json['reference']),
      acceptedSignaturePng: serializer.fromJson<Uint8List?>(
        json['acceptedSignaturePng'],
      ),
      acceptedBy: serializer.fromJson<String>(json['acceptedBy']),
      acceptedAt: serializer.fromJson<DateTime?>(json['acceptedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'kind': serializer.toJson<String>(kind),
      'number': serializer.toJson<String>(number),
      'status': serializer.toJson<String>(status),
      'issueDate': serializer.toJson<DateTime>(issueDate),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'linesJson': serializer.toJson<String>(linesJson),
      'clientId': serializer.toJson<String?>(clientId),
      'clientName': serializer.toJson<String>(clientName),
      'clientAddress': serializer.toJson<String>(clientAddress),
      'clientVatNumber': serializer.toJson<String>(clientVatNumber),
      'notes': serializer.toJson<String>(notes),
      'depositPercent': serializer.toJson<int>(depositPercent),
      'discountBasisPoints': serializer.toJson<int>(discountBasisPoints),
      'withholdingBasisPoints': serializer.toJson<int>(withholdingBasisPoints),
      'pricesIncludeTax': serializer.toJson<bool>(pricesIncludeTax),
      'sourceEstimateId': serializer.toJson<String?>(sourceEstimateId),
      'paidAt': serializer.toJson<DateTime?>(paidAt),
      'paymentsJson': serializer.toJson<String>(paymentsJson),
      'repeatMonths': serializer.toJson<int>(repeatMonths),
      'nextRepeatOn': serializer.toJson<DateTime?>(nextRepeatOn),
      'reference': serializer.toJson<String>(reference),
      'acceptedSignaturePng': serializer.toJson<Uint8List?>(
        acceptedSignaturePng,
      ),
      'acceptedBy': serializer.toJson<String>(acceptedBy),
      'acceptedAt': serializer.toJson<DateTime?>(acceptedAt),
    };
  }

  DocumentRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? kind,
    String? number,
    String? status,
    DateTime? issueDate,
    DateTime? dueDate,
    String? currencyCode,
    String? linesJson,
    Value<String?> clientId = const Value.absent(),
    String? clientName,
    String? clientAddress,
    String? clientVatNumber,
    String? notes,
    int? depositPercent,
    int? discountBasisPoints,
    int? withholdingBasisPoints,
    bool? pricesIncludeTax,
    Value<String?> sourceEstimateId = const Value.absent(),
    Value<DateTime?> paidAt = const Value.absent(),
    String? paymentsJson,
    int? repeatMonths,
    Value<DateTime?> nextRepeatOn = const Value.absent(),
    String? reference,
    Value<Uint8List?> acceptedSignaturePng = const Value.absent(),
    String? acceptedBy,
    Value<DateTime?> acceptedAt = const Value.absent(),
  }) => DocumentRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    kind: kind ?? this.kind,
    number: number ?? this.number,
    status: status ?? this.status,
    issueDate: issueDate ?? this.issueDate,
    dueDate: dueDate ?? this.dueDate,
    currencyCode: currencyCode ?? this.currencyCode,
    linesJson: linesJson ?? this.linesJson,
    clientId: clientId.present ? clientId.value : this.clientId,
    clientName: clientName ?? this.clientName,
    clientAddress: clientAddress ?? this.clientAddress,
    clientVatNumber: clientVatNumber ?? this.clientVatNumber,
    notes: notes ?? this.notes,
    depositPercent: depositPercent ?? this.depositPercent,
    discountBasisPoints: discountBasisPoints ?? this.discountBasisPoints,
    withholdingBasisPoints:
        withholdingBasisPoints ?? this.withholdingBasisPoints,
    pricesIncludeTax: pricesIncludeTax ?? this.pricesIncludeTax,
    sourceEstimateId: sourceEstimateId.present
        ? sourceEstimateId.value
        : this.sourceEstimateId,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
    paymentsJson: paymentsJson ?? this.paymentsJson,
    repeatMonths: repeatMonths ?? this.repeatMonths,
    nextRepeatOn: nextRepeatOn.present ? nextRepeatOn.value : this.nextRepeatOn,
    reference: reference ?? this.reference,
    acceptedSignaturePng: acceptedSignaturePng.present
        ? acceptedSignaturePng.value
        : this.acceptedSignaturePng,
    acceptedBy: acceptedBy ?? this.acceptedBy,
    acceptedAt: acceptedAt.present ? acceptedAt.value : this.acceptedAt,
  );
  DocumentRow copyWithCompanion(DocumentsCompanion data) {
    return DocumentRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      kind: data.kind.present ? data.kind.value : this.kind,
      number: data.number.present ? data.number.value : this.number,
      status: data.status.present ? data.status.value : this.status,
      issueDate: data.issueDate.present ? data.issueDate.value : this.issueDate,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      linesJson: data.linesJson.present ? data.linesJson.value : this.linesJson,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      clientName: data.clientName.present
          ? data.clientName.value
          : this.clientName,
      clientAddress: data.clientAddress.present
          ? data.clientAddress.value
          : this.clientAddress,
      clientVatNumber: data.clientVatNumber.present
          ? data.clientVatNumber.value
          : this.clientVatNumber,
      notes: data.notes.present ? data.notes.value : this.notes,
      depositPercent: data.depositPercent.present
          ? data.depositPercent.value
          : this.depositPercent,
      discountBasisPoints: data.discountBasisPoints.present
          ? data.discountBasisPoints.value
          : this.discountBasisPoints,
      withholdingBasisPoints: data.withholdingBasisPoints.present
          ? data.withholdingBasisPoints.value
          : this.withholdingBasisPoints,
      pricesIncludeTax: data.pricesIncludeTax.present
          ? data.pricesIncludeTax.value
          : this.pricesIncludeTax,
      sourceEstimateId: data.sourceEstimateId.present
          ? data.sourceEstimateId.value
          : this.sourceEstimateId,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      paymentsJson: data.paymentsJson.present
          ? data.paymentsJson.value
          : this.paymentsJson,
      repeatMonths: data.repeatMonths.present
          ? data.repeatMonths.value
          : this.repeatMonths,
      nextRepeatOn: data.nextRepeatOn.present
          ? data.nextRepeatOn.value
          : this.nextRepeatOn,
      reference: data.reference.present ? data.reference.value : this.reference,
      acceptedSignaturePng: data.acceptedSignaturePng.present
          ? data.acceptedSignaturePng.value
          : this.acceptedSignaturePng,
      acceptedBy: data.acceptedBy.present
          ? data.acceptedBy.value
          : this.acceptedBy,
      acceptedAt: data.acceptedAt.present
          ? data.acceptedAt.value
          : this.acceptedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('kind: $kind, ')
          ..write('number: $number, ')
          ..write('status: $status, ')
          ..write('issueDate: $issueDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('linesJson: $linesJson, ')
          ..write('clientId: $clientId, ')
          ..write('clientName: $clientName, ')
          ..write('clientAddress: $clientAddress, ')
          ..write('clientVatNumber: $clientVatNumber, ')
          ..write('notes: $notes, ')
          ..write('depositPercent: $depositPercent, ')
          ..write('discountBasisPoints: $discountBasisPoints, ')
          ..write('withholdingBasisPoints: $withholdingBasisPoints, ')
          ..write('pricesIncludeTax: $pricesIncludeTax, ')
          ..write('sourceEstimateId: $sourceEstimateId, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentsJson: $paymentsJson, ')
          ..write('repeatMonths: $repeatMonths, ')
          ..write('nextRepeatOn: $nextRepeatOn, ')
          ..write('reference: $reference, ')
          ..write('acceptedSignaturePng: $acceptedSignaturePng, ')
          ..write('acceptedBy: $acceptedBy, ')
          ..write('acceptedAt: $acceptedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    kind,
    number,
    status,
    issueDate,
    dueDate,
    currencyCode,
    linesJson,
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
    paymentsJson,
    repeatMonths,
    nextRepeatOn,
    reference,
    $driftBlobEquality.hash(acceptedSignaturePng),
    acceptedBy,
    acceptedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.kind == this.kind &&
          other.number == this.number &&
          other.status == this.status &&
          other.issueDate == this.issueDate &&
          other.dueDate == this.dueDate &&
          other.currencyCode == this.currencyCode &&
          other.linesJson == this.linesJson &&
          other.clientId == this.clientId &&
          other.clientName == this.clientName &&
          other.clientAddress == this.clientAddress &&
          other.clientVatNumber == this.clientVatNumber &&
          other.notes == this.notes &&
          other.depositPercent == this.depositPercent &&
          other.discountBasisPoints == this.discountBasisPoints &&
          other.withholdingBasisPoints == this.withholdingBasisPoints &&
          other.pricesIncludeTax == this.pricesIncludeTax &&
          other.sourceEstimateId == this.sourceEstimateId &&
          other.paidAt == this.paidAt &&
          other.paymentsJson == this.paymentsJson &&
          other.repeatMonths == this.repeatMonths &&
          other.nextRepeatOn == this.nextRepeatOn &&
          other.reference == this.reference &&
          $driftBlobEquality.equals(
            other.acceptedSignaturePng,
            this.acceptedSignaturePng,
          ) &&
          other.acceptedBy == this.acceptedBy &&
          other.acceptedAt == this.acceptedAt);
}

class DocumentsCompanion extends UpdateCompanion<DocumentRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> kind;
  final Value<String> number;
  final Value<String> status;
  final Value<DateTime> issueDate;
  final Value<DateTime> dueDate;
  final Value<String> currencyCode;
  final Value<String> linesJson;
  final Value<String?> clientId;
  final Value<String> clientName;
  final Value<String> clientAddress;
  final Value<String> clientVatNumber;
  final Value<String> notes;
  final Value<int> depositPercent;
  final Value<int> discountBasisPoints;
  final Value<int> withholdingBasisPoints;
  final Value<bool> pricesIncludeTax;
  final Value<String?> sourceEstimateId;
  final Value<DateTime?> paidAt;
  final Value<String> paymentsJson;
  final Value<int> repeatMonths;
  final Value<DateTime?> nextRepeatOn;
  final Value<String> reference;
  final Value<Uint8List?> acceptedSignaturePng;
  final Value<String> acceptedBy;
  final Value<DateTime?> acceptedAt;
  final Value<int> rowid;
  const DocumentsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.kind = const Value.absent(),
    this.number = const Value.absent(),
    this.status = const Value.absent(),
    this.issueDate = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.linesJson = const Value.absent(),
    this.clientId = const Value.absent(),
    this.clientName = const Value.absent(),
    this.clientAddress = const Value.absent(),
    this.clientVatNumber = const Value.absent(),
    this.notes = const Value.absent(),
    this.depositPercent = const Value.absent(),
    this.discountBasisPoints = const Value.absent(),
    this.withholdingBasisPoints = const Value.absent(),
    this.pricesIncludeTax = const Value.absent(),
    this.sourceEstimateId = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentsJson = const Value.absent(),
    this.repeatMonths = const Value.absent(),
    this.nextRepeatOn = const Value.absent(),
    this.reference = const Value.absent(),
    this.acceptedSignaturePng = const Value.absent(),
    this.acceptedBy = const Value.absent(),
    this.acceptedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String kind,
    required String number,
    required String status,
    required DateTime issueDate,
    required DateTime dueDate,
    required String currencyCode,
    required String linesJson,
    this.clientId = const Value.absent(),
    this.clientName = const Value.absent(),
    this.clientAddress = const Value.absent(),
    this.clientVatNumber = const Value.absent(),
    this.notes = const Value.absent(),
    this.depositPercent = const Value.absent(),
    this.discountBasisPoints = const Value.absent(),
    this.withholdingBasisPoints = const Value.absent(),
    this.pricesIncludeTax = const Value.absent(),
    this.sourceEstimateId = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentsJson = const Value.absent(),
    this.repeatMonths = const Value.absent(),
    this.nextRepeatOn = const Value.absent(),
    this.reference = const Value.absent(),
    this.acceptedSignaturePng = const Value.absent(),
    this.acceptedBy = const Value.absent(),
    this.acceptedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       kind = Value(kind),
       number = Value(number),
       status = Value(status),
       issueDate = Value(issueDate),
       dueDate = Value(dueDate),
       currencyCode = Value(currencyCode),
       linesJson = Value(linesJson);
  static Insertable<DocumentRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? kind,
    Expression<String>? number,
    Expression<String>? status,
    Expression<DateTime>? issueDate,
    Expression<DateTime>? dueDate,
    Expression<String>? currencyCode,
    Expression<String>? linesJson,
    Expression<String>? clientId,
    Expression<String>? clientName,
    Expression<String>? clientAddress,
    Expression<String>? clientVatNumber,
    Expression<String>? notes,
    Expression<int>? depositPercent,
    Expression<int>? discountBasisPoints,
    Expression<int>? withholdingBasisPoints,
    Expression<bool>? pricesIncludeTax,
    Expression<String>? sourceEstimateId,
    Expression<DateTime>? paidAt,
    Expression<String>? paymentsJson,
    Expression<int>? repeatMonths,
    Expression<DateTime>? nextRepeatOn,
    Expression<String>? reference,
    Expression<Uint8List>? acceptedSignaturePng,
    Expression<String>? acceptedBy,
    Expression<DateTime>? acceptedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (kind != null) 'kind': kind,
      if (number != null) 'number': number,
      if (status != null) 'status': status,
      if (issueDate != null) 'issue_date': issueDate,
      if (dueDate != null) 'due_date': dueDate,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (linesJson != null) 'lines_json': linesJson,
      if (clientId != null) 'client_id': clientId,
      if (clientName != null) 'client_name': clientName,
      if (clientAddress != null) 'client_address': clientAddress,
      if (clientVatNumber != null) 'client_vat_number': clientVatNumber,
      if (notes != null) 'notes': notes,
      if (depositPercent != null) 'deposit_percent': depositPercent,
      if (discountBasisPoints != null)
        'discount_basis_points': discountBasisPoints,
      if (withholdingBasisPoints != null)
        'withholding_basis_points': withholdingBasisPoints,
      if (pricesIncludeTax != null) 'prices_include_tax': pricesIncludeTax,
      if (sourceEstimateId != null) 'source_estimate_id': sourceEstimateId,
      if (paidAt != null) 'paid_at': paidAt,
      if (paymentsJson != null) 'payments_json': paymentsJson,
      if (repeatMonths != null) 'repeat_months': repeatMonths,
      if (nextRepeatOn != null) 'next_repeat_on': nextRepeatOn,
      if (reference != null) 'reference': reference,
      if (acceptedSignaturePng != null)
        'accepted_signature_png': acceptedSignaturePng,
      if (acceptedBy != null) 'accepted_by': acceptedBy,
      if (acceptedAt != null) 'accepted_at': acceptedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? kind,
    Value<String>? number,
    Value<String>? status,
    Value<DateTime>? issueDate,
    Value<DateTime>? dueDate,
    Value<String>? currencyCode,
    Value<String>? linesJson,
    Value<String?>? clientId,
    Value<String>? clientName,
    Value<String>? clientAddress,
    Value<String>? clientVatNumber,
    Value<String>? notes,
    Value<int>? depositPercent,
    Value<int>? discountBasisPoints,
    Value<int>? withholdingBasisPoints,
    Value<bool>? pricesIncludeTax,
    Value<String?>? sourceEstimateId,
    Value<DateTime?>? paidAt,
    Value<String>? paymentsJson,
    Value<int>? repeatMonths,
    Value<DateTime?>? nextRepeatOn,
    Value<String>? reference,
    Value<Uint8List?>? acceptedSignaturePng,
    Value<String>? acceptedBy,
    Value<DateTime?>? acceptedAt,
    Value<int>? rowid,
  }) {
    return DocumentsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      kind: kind ?? this.kind,
      number: number ?? this.number,
      status: status ?? this.status,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      currencyCode: currencyCode ?? this.currencyCode,
      linesJson: linesJson ?? this.linesJson,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      clientAddress: clientAddress ?? this.clientAddress,
      clientVatNumber: clientVatNumber ?? this.clientVatNumber,
      notes: notes ?? this.notes,
      depositPercent: depositPercent ?? this.depositPercent,
      discountBasisPoints: discountBasisPoints ?? this.discountBasisPoints,
      withholdingBasisPoints:
          withholdingBasisPoints ?? this.withholdingBasisPoints,
      pricesIncludeTax: pricesIncludeTax ?? this.pricesIncludeTax,
      sourceEstimateId: sourceEstimateId ?? this.sourceEstimateId,
      paidAt: paidAt ?? this.paidAt,
      paymentsJson: paymentsJson ?? this.paymentsJson,
      repeatMonths: repeatMonths ?? this.repeatMonths,
      nextRepeatOn: nextRepeatOn ?? this.nextRepeatOn,
      reference: reference ?? this.reference,
      acceptedSignaturePng: acceptedSignaturePng ?? this.acceptedSignaturePng,
      acceptedBy: acceptedBy ?? this.acceptedBy,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (number.present) {
      map['number'] = Variable<String>(number.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (issueDate.present) {
      map['issue_date'] = Variable<DateTime>(issueDate.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (linesJson.present) {
      map['lines_json'] = Variable<String>(linesJson.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (clientName.present) {
      map['client_name'] = Variable<String>(clientName.value);
    }
    if (clientAddress.present) {
      map['client_address'] = Variable<String>(clientAddress.value);
    }
    if (clientVatNumber.present) {
      map['client_vat_number'] = Variable<String>(clientVatNumber.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (depositPercent.present) {
      map['deposit_percent'] = Variable<int>(depositPercent.value);
    }
    if (discountBasisPoints.present) {
      map['discount_basis_points'] = Variable<int>(discountBasisPoints.value);
    }
    if (withholdingBasisPoints.present) {
      map['withholding_basis_points'] = Variable<int>(
        withholdingBasisPoints.value,
      );
    }
    if (pricesIncludeTax.present) {
      map['prices_include_tax'] = Variable<bool>(pricesIncludeTax.value);
    }
    if (sourceEstimateId.present) {
      map['source_estimate_id'] = Variable<String>(sourceEstimateId.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    if (paymentsJson.present) {
      map['payments_json'] = Variable<String>(paymentsJson.value);
    }
    if (repeatMonths.present) {
      map['repeat_months'] = Variable<int>(repeatMonths.value);
    }
    if (nextRepeatOn.present) {
      map['next_repeat_on'] = Variable<DateTime>(nextRepeatOn.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (acceptedSignaturePng.present) {
      map['accepted_signature_png'] = Variable<Uint8List>(
        acceptedSignaturePng.value,
      );
    }
    if (acceptedBy.present) {
      map['accepted_by'] = Variable<String>(acceptedBy.value);
    }
    if (acceptedAt.present) {
      map['accepted_at'] = Variable<DateTime>(acceptedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('kind: $kind, ')
          ..write('number: $number, ')
          ..write('status: $status, ')
          ..write('issueDate: $issueDate, ')
          ..write('dueDate: $dueDate, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('linesJson: $linesJson, ')
          ..write('clientId: $clientId, ')
          ..write('clientName: $clientName, ')
          ..write('clientAddress: $clientAddress, ')
          ..write('clientVatNumber: $clientVatNumber, ')
          ..write('notes: $notes, ')
          ..write('depositPercent: $depositPercent, ')
          ..write('discountBasisPoints: $discountBasisPoints, ')
          ..write('withholdingBasisPoints: $withholdingBasisPoints, ')
          ..write('pricesIncludeTax: $pricesIncludeTax, ')
          ..write('sourceEstimateId: $sourceEstimateId, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentsJson: $paymentsJson, ')
          ..write('repeatMonths: $repeatMonths, ')
          ..write('nextRepeatOn: $nextRepeatOn, ')
          ..write('reference: $reference, ')
          ..write('acceptedSignaturePng: $acceptedSignaturePng, ')
          ..write('acceptedBy: $acceptedBy, ')
          ..write('acceptedAt: $acceptedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedItemsTable extends SavedItems
    with TableInfo<$SavedItemsTable, SavedItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(maxTextLength: 200),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMinorMeta = const VerificationMeta(
    'unitPriceMinor',
  );
  @override
  late final GeneratedColumn<int> unitPriceMinor = GeneratedColumn<int>(
    'unit_price_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    description,
    unitPriceMinor,
    unit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('unit_price_minor')) {
      context.handle(
        _unitPriceMinorMeta,
        unitPriceMinor.isAcceptableOrUnknown(
          data['unit_price_minor']!,
          _unitPriceMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMinorMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      unitPriceMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_minor'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
    );
  }

  @override
  $SavedItemsTable createAlias(String alias) {
    return $SavedItemsTable(attachedDatabase, alias);
  }
}

class SavedItemRow extends DataClass implements Insertable<SavedItemRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final String description;
  final int unitPriceMinor;
  final String unit;
  const SavedItemRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.description,
    required this.unitPriceMinor,
    required this.unit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['description'] = Variable<String>(description);
    map['unit_price_minor'] = Variable<int>(unitPriceMinor);
    map['unit'] = Variable<String>(unit);
    return map;
  }

  SavedItemsCompanion toCompanion(bool nullToAbsent) {
    return SavedItemsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      description: Value(description),
      unitPriceMinor: Value(unitPriceMinor),
      unit: Value(unit),
    );
  }

  factory SavedItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedItemRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      description: serializer.fromJson<String>(json['description']),
      unitPriceMinor: serializer.fromJson<int>(json['unitPriceMinor']),
      unit: serializer.fromJson<String>(json['unit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'description': serializer.toJson<String>(description),
      'unitPriceMinor': serializer.toJson<int>(unitPriceMinor),
      'unit': serializer.toJson<String>(unit),
    };
  }

  SavedItemRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    String? description,
    int? unitPriceMinor,
    String? unit,
  }) => SavedItemRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    description: description ?? this.description,
    unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
    unit: unit ?? this.unit,
  );
  SavedItemRow copyWithCompanion(SavedItemsCompanion data) {
    return SavedItemRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      description: data.description.present
          ? data.description.value
          : this.description,
      unitPriceMinor: data.unitPriceMinor.present
          ? data.unitPriceMinor.value
          : this.unitPriceMinor,
      unit: data.unit.present ? data.unit.value : this.unit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedItemRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('description: $description, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('unit: $unit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    description,
    unitPriceMinor,
    unit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedItemRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.description == this.description &&
          other.unitPriceMinor == this.unitPriceMinor &&
          other.unit == this.unit);
}

class SavedItemsCompanion extends UpdateCompanion<SavedItemRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<String> description;
  final Value<int> unitPriceMinor;
  final Value<String> unit;
  final Value<int> rowid;
  const SavedItemsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.description = const Value.absent(),
    this.unitPriceMinor = const Value.absent(),
    this.unit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedItemsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required String description,
    required int unitPriceMinor,
    this.unit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       description = Value(description),
       unitPriceMinor = Value(unitPriceMinor);
  static Insertable<SavedItemRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<String>? description,
    Expression<int>? unitPriceMinor,
    Expression<String>? unit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (description != null) 'description': description,
      if (unitPriceMinor != null) 'unit_price_minor': unitPriceMinor,
      if (unit != null) 'unit': unit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedItemsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<String>? description,
    Value<int>? unitPriceMinor,
    Value<String>? unit,
    Value<int>? rowid,
  }) {
    return SavedItemsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      description: description ?? this.description,
      unitPriceMinor: unitPriceMinor ?? this.unitPriceMinor,
      unit: unit ?? this.unit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (unitPriceMinor.present) {
      map['unit_price_minor'] = Variable<int>(unitPriceMinor.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedItemsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('description: $description, ')
          ..write('unitPriceMinor: $unitPriceMinor, ')
          ..write('unit: $unit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DocumentCountersTable extends DocumentCounters
    with TableInfo<$DocumentCountersTable, DocumentCounterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DocumentCountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSequenceMeta = const VerificationMeta(
    'lastSequence',
  );
  @override
  late final GeneratedColumn<int> lastSequence = GeneratedColumn<int>(
    'last_sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [kind, year, lastSequence];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'document_counters';
  @override
  VerificationContext validateIntegrity(
    Insertable<DocumentCounterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('last_sequence')) {
      context.handle(
        _lastSequenceMeta,
        lastSequence.isAcceptableOrUnknown(
          data['last_sequence']!,
          _lastSequenceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSequenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kind, year};
  @override
  DocumentCounterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DocumentCounterRow(
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      lastSequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_sequence'],
      )!,
    );
  }

  @override
  $DocumentCountersTable createAlias(String alias) {
    return $DocumentCountersTable(attachedDatabase, alias);
  }
}

class DocumentCounterRow extends DataClass
    implements Insertable<DocumentCounterRow> {
  final String kind;
  final int year;
  final int lastSequence;
  const DocumentCounterRow({
    required this.kind,
    required this.year,
    required this.lastSequence,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kind'] = Variable<String>(kind);
    map['year'] = Variable<int>(year);
    map['last_sequence'] = Variable<int>(lastSequence);
    return map;
  }

  DocumentCountersCompanion toCompanion(bool nullToAbsent) {
    return DocumentCountersCompanion(
      kind: Value(kind),
      year: Value(year),
      lastSequence: Value(lastSequence),
    );
  }

  factory DocumentCounterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DocumentCounterRow(
      kind: serializer.fromJson<String>(json['kind']),
      year: serializer.fromJson<int>(json['year']),
      lastSequence: serializer.fromJson<int>(json['lastSequence']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kind': serializer.toJson<String>(kind),
      'year': serializer.toJson<int>(year),
      'lastSequence': serializer.toJson<int>(lastSequence),
    };
  }

  DocumentCounterRow copyWith({String? kind, int? year, int? lastSequence}) =>
      DocumentCounterRow(
        kind: kind ?? this.kind,
        year: year ?? this.year,
        lastSequence: lastSequence ?? this.lastSequence,
      );
  DocumentCounterRow copyWithCompanion(DocumentCountersCompanion data) {
    return DocumentCounterRow(
      kind: data.kind.present ? data.kind.value : this.kind,
      year: data.year.present ? data.year.value : this.year,
      lastSequence: data.lastSequence.present
          ? data.lastSequence.value
          : this.lastSequence,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DocumentCounterRow(')
          ..write('kind: $kind, ')
          ..write('year: $year, ')
          ..write('lastSequence: $lastSequence')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kind, year, lastSequence);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DocumentCounterRow &&
          other.kind == this.kind &&
          other.year == this.year &&
          other.lastSequence == this.lastSequence);
}

class DocumentCountersCompanion extends UpdateCompanion<DocumentCounterRow> {
  final Value<String> kind;
  final Value<int> year;
  final Value<int> lastSequence;
  final Value<int> rowid;
  const DocumentCountersCompanion({
    this.kind = const Value.absent(),
    this.year = const Value.absent(),
    this.lastSequence = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DocumentCountersCompanion.insert({
    required String kind,
    required int year,
    required int lastSequence,
    this.rowid = const Value.absent(),
  }) : kind = Value(kind),
       year = Value(year),
       lastSequence = Value(lastSequence);
  static Insertable<DocumentCounterRow> custom({
    Expression<String>? kind,
    Expression<int>? year,
    Expression<int>? lastSequence,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kind != null) 'kind': kind,
      if (year != null) 'year': year,
      if (lastSequence != null) 'last_sequence': lastSequence,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DocumentCountersCompanion copyWith({
    Value<String>? kind,
    Value<int>? year,
    Value<int>? lastSequence,
    Value<int>? rowid,
  }) {
    return DocumentCountersCompanion(
      kind: kind ?? this.kind,
      year: year ?? this.year,
      lastSequence: lastSequence ?? this.lastSequence,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (lastSequence.present) {
      map['last_sequence'] = Variable<int>(lastSequence.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DocumentCountersCompanion(')
          ..write('kind: $kind, ')
          ..write('year: $year, ')
          ..write('lastSequence: $lastSequence, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExpensesTable extends Expenses
    with TableInfo<$ExpensesTable, ExpenseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpensesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _spentOnMeta = const VerificationMeta(
    'spentOn',
  );
  @override
  late final GeneratedColumn<DateTime> spentOn = GeneratedColumn<DateTime>(
    'spent_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vatMinorMeta = const VerificationMeta(
    'vatMinor',
  );
  @override
  late final GeneratedColumn<int> vatMinor = GeneratedColumn<int>(
    'vat_minor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 3,
      maxTextLength: 3,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierMeta = const VerificationMeta(
    'supplier',
  );
  @override
  late final GeneratedColumn<String> supplier = GeneratedColumn<String>(
    'supplier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _receiptJpgMeta = const VerificationMeta(
    'receiptJpg',
  );
  @override
  late final GeneratedColumn<Uint8List> receiptJpg = GeneratedColumn<Uint8List>(
    'receipt_jpg',
    aliasedName,
    true,
    type: DriftSqlType.blob,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMilliMeta = const VerificationMeta(
    'distanceMilli',
  );
  @override
  late final GeneratedColumn<int> distanceMilli = GeneratedColumn<int>(
    'distance_milli',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    spentOn,
    category,
    amountMinor,
    vatMinor,
    currencyCode,
    supplier,
    description,
    receiptJpg,
    distanceMilli,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExpenseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('spent_on')) {
      context.handle(
        _spentOnMeta,
        spentOn.isAcceptableOrUnknown(data['spent_on']!, _spentOnMeta),
      );
    } else if (isInserting) {
      context.missing(_spentOnMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountMinorMeta);
    }
    if (data.containsKey('vat_minor')) {
      context.handle(
        _vatMinorMeta,
        vatMinor.isAcceptableOrUnknown(data['vat_minor']!, _vatMinorMeta),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currencyCodeMeta);
    }
    if (data.containsKey('supplier')) {
      context.handle(
        _supplierMeta,
        supplier.isAcceptableOrUnknown(data['supplier']!, _supplierMeta),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('receipt_jpg')) {
      context.handle(
        _receiptJpgMeta,
        receiptJpg.isAcceptableOrUnknown(data['receipt_jpg']!, _receiptJpgMeta),
      );
    }
    if (data.containsKey('distance_milli')) {
      context.handle(
        _distanceMilliMeta,
        distanceMilli.isAcceptableOrUnknown(
          data['distance_milli']!,
          _distanceMilliMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      spentOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}spent_on'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      )!,
      vatMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vat_minor'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      supplier: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      receiptJpg: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}receipt_jpg'],
      ),
      distanceMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_milli'],
      )!,
    );
  }

  @override
  $ExpensesTable createAlias(String alias) {
    return $ExpensesTable(attachedDatabase, alias);
  }
}

class ExpenseRow extends DataClass implements Insertable<ExpenseRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final DateTime spentOn;
  final String category;
  final int amountMinor;
  final int vatMinor;
  final String currencyCode;
  final String supplier;
  final String description;
  final Uint8List? receiptJpg;
  final int distanceMilli;
  const ExpenseRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.spentOn,
    required this.category,
    required this.amountMinor,
    required this.vatMinor,
    required this.currencyCode,
    required this.supplier,
    required this.description,
    this.receiptJpg,
    required this.distanceMilli,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['spent_on'] = Variable<DateTime>(spentOn);
    map['category'] = Variable<String>(category);
    map['amount_minor'] = Variable<int>(amountMinor);
    map['vat_minor'] = Variable<int>(vatMinor);
    map['currency_code'] = Variable<String>(currencyCode);
    map['supplier'] = Variable<String>(supplier);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || receiptJpg != null) {
      map['receipt_jpg'] = Variable<Uint8List>(receiptJpg);
    }
    map['distance_milli'] = Variable<int>(distanceMilli);
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      spentOn: Value(spentOn),
      category: Value(category),
      amountMinor: Value(amountMinor),
      vatMinor: Value(vatMinor),
      currencyCode: Value(currencyCode),
      supplier: Value(supplier),
      description: Value(description),
      receiptJpg: receiptJpg == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptJpg),
      distanceMilli: Value(distanceMilli),
    );
  }

  factory ExpenseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      spentOn: serializer.fromJson<DateTime>(json['spentOn']),
      category: serializer.fromJson<String>(json['category']),
      amountMinor: serializer.fromJson<int>(json['amountMinor']),
      vatMinor: serializer.fromJson<int>(json['vatMinor']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      supplier: serializer.fromJson<String>(json['supplier']),
      description: serializer.fromJson<String>(json['description']),
      receiptJpg: serializer.fromJson<Uint8List?>(json['receiptJpg']),
      distanceMilli: serializer.fromJson<int>(json['distanceMilli']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'spentOn': serializer.toJson<DateTime>(spentOn),
      'category': serializer.toJson<String>(category),
      'amountMinor': serializer.toJson<int>(amountMinor),
      'vatMinor': serializer.toJson<int>(vatMinor),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'supplier': serializer.toJson<String>(supplier),
      'description': serializer.toJson<String>(description),
      'receiptJpg': serializer.toJson<Uint8List?>(receiptJpg),
      'distanceMilli': serializer.toJson<int>(distanceMilli),
    };
  }

  ExpenseRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    DateTime? spentOn,
    String? category,
    int? amountMinor,
    int? vatMinor,
    String? currencyCode,
    String? supplier,
    String? description,
    Value<Uint8List?> receiptJpg = const Value.absent(),
    int? distanceMilli,
  }) => ExpenseRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    spentOn: spentOn ?? this.spentOn,
    category: category ?? this.category,
    amountMinor: amountMinor ?? this.amountMinor,
    vatMinor: vatMinor ?? this.vatMinor,
    currencyCode: currencyCode ?? this.currencyCode,
    supplier: supplier ?? this.supplier,
    description: description ?? this.description,
    receiptJpg: receiptJpg.present ? receiptJpg.value : this.receiptJpg,
    distanceMilli: distanceMilli ?? this.distanceMilli,
  );
  ExpenseRow copyWithCompanion(ExpensesCompanion data) {
    return ExpenseRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      spentOn: data.spentOn.present ? data.spentOn.value : this.spentOn,
      category: data.category.present ? data.category.value : this.category,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      vatMinor: data.vatMinor.present ? data.vatMinor.value : this.vatMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      supplier: data.supplier.present ? data.supplier.value : this.supplier,
      description: data.description.present
          ? data.description.value
          : this.description,
      receiptJpg: data.receiptJpg.present
          ? data.receiptJpg.value
          : this.receiptJpg,
      distanceMilli: data.distanceMilli.present
          ? data.distanceMilli.value
          : this.distanceMilli,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('spentOn: $spentOn, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('vatMinor: $vatMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('supplier: $supplier, ')
          ..write('description: $description, ')
          ..write('receiptJpg: $receiptJpg, ')
          ..write('distanceMilli: $distanceMilli')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    spentOn,
    category,
    amountMinor,
    vatMinor,
    currencyCode,
    supplier,
    description,
    $driftBlobEquality.hash(receiptJpg),
    distanceMilli,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.spentOn == this.spentOn &&
          other.category == this.category &&
          other.amountMinor == this.amountMinor &&
          other.vatMinor == this.vatMinor &&
          other.currencyCode == this.currencyCode &&
          other.supplier == this.supplier &&
          other.description == this.description &&
          $driftBlobEquality.equals(other.receiptJpg, this.receiptJpg) &&
          other.distanceMilli == this.distanceMilli);
}

class ExpensesCompanion extends UpdateCompanion<ExpenseRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<DateTime> spentOn;
  final Value<String> category;
  final Value<int> amountMinor;
  final Value<int> vatMinor;
  final Value<String> currencyCode;
  final Value<String> supplier;
  final Value<String> description;
  final Value<Uint8List?> receiptJpg;
  final Value<int> distanceMilli;
  final Value<int> rowid;
  const ExpensesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.spentOn = const Value.absent(),
    this.category = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.vatMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.supplier = const Value.absent(),
    this.description = const Value.absent(),
    this.receiptJpg = const Value.absent(),
    this.distanceMilli = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExpensesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime spentOn,
    required String category,
    required int amountMinor,
    this.vatMinor = const Value.absent(),
    required String currencyCode,
    this.supplier = const Value.absent(),
    this.description = const Value.absent(),
    this.receiptJpg = const Value.absent(),
    this.distanceMilli = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       spentOn = Value(spentOn),
       category = Value(category),
       amountMinor = Value(amountMinor),
       currencyCode = Value(currencyCode);
  static Insertable<ExpenseRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<DateTime>? spentOn,
    Expression<String>? category,
    Expression<int>? amountMinor,
    Expression<int>? vatMinor,
    Expression<String>? currencyCode,
    Expression<String>? supplier,
    Expression<String>? description,
    Expression<Uint8List>? receiptJpg,
    Expression<int>? distanceMilli,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (spentOn != null) 'spent_on': spentOn,
      if (category != null) 'category': category,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (vatMinor != null) 'vat_minor': vatMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (supplier != null) 'supplier': supplier,
      if (description != null) 'description': description,
      if (receiptJpg != null) 'receipt_jpg': receiptJpg,
      if (distanceMilli != null) 'distance_milli': distanceMilli,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExpensesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<DateTime>? spentOn,
    Value<String>? category,
    Value<int>? amountMinor,
    Value<int>? vatMinor,
    Value<String>? currencyCode,
    Value<String>? supplier,
    Value<String>? description,
    Value<Uint8List?>? receiptJpg,
    Value<int>? distanceMilli,
    Value<int>? rowid,
  }) {
    return ExpensesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      spentOn: spentOn ?? this.spentOn,
      category: category ?? this.category,
      amountMinor: amountMinor ?? this.amountMinor,
      vatMinor: vatMinor ?? this.vatMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      supplier: supplier ?? this.supplier,
      description: description ?? this.description,
      receiptJpg: receiptJpg ?? this.receiptJpg,
      distanceMilli: distanceMilli ?? this.distanceMilli,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (spentOn.present) {
      map['spent_on'] = Variable<DateTime>(spentOn.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (vatMinor.present) {
      map['vat_minor'] = Variable<int>(vatMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (supplier.present) {
      map['supplier'] = Variable<String>(supplier.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (receiptJpg.present) {
      map['receipt_jpg'] = Variable<Uint8List>(receiptJpg.value);
    }
    if (distanceMilli.present) {
      map['distance_milli'] = Variable<int>(distanceMilli.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('spentOn: $spentOn, ')
          ..write('category: $category, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('vatMinor: $vatMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('supplier: $supplier, ')
          ..write('description: $description, ')
          ..write('receiptJpg: $receiptJpg, ')
          ..write('distanceMilli: $distanceMilli, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TimeEntriesTable extends TimeEntries
    with TableInfo<$TimeEntriesTable, TimeEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TimeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientNameMeta = const VerificationMeta(
    'clientName',
  );
  @override
  late final GeneratedColumn<String> clientName = GeneratedColumn<String>(
    'client_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<String> invoiceId = GeneratedColumn<String>(
    'invoice_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    startedAt,
    endedAt,
    clientId,
    clientName,
    note,
    invoiceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'time_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<TimeEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    }
    if (data.containsKey('client_name')) {
      context.handle(
        _clientNameMeta,
        clientName.isAcceptableOrUnknown(data['client_name']!, _clientNameMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TimeEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TimeEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      ),
      clientName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_name'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_id'],
      ),
    );
  }

  @override
  $TimeEntriesTable createAlias(String alias) {
    return $TimeEntriesTable(attachedDatabase, alias);
  }
}

class TimeEntryRow extends DataClass implements Insertable<TimeEntryRow> {
  /// UUID v7 generated on the device.
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Soft delete (tombstone), so deletes can be synced.
  final DateTime? deletedAt;

  /// Server version; 0 until the server accepts the record.
  final int version;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? clientId;
  final String clientName;
  final String note;
  final String? invoiceId;
  const TimeEntryRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.version,
    required this.startedAt,
    this.endedAt,
    this.clientId,
    required this.clientName,
    required this.note,
    this.invoiceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['version'] = Variable<int>(version);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || clientId != null) {
      map['client_id'] = Variable<String>(clientId);
    }
    map['client_name'] = Variable<String>(clientName);
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || invoiceId != null) {
      map['invoice_id'] = Variable<String>(invoiceId);
    }
    return map;
  }

  TimeEntriesCompanion toCompanion(bool nullToAbsent) {
    return TimeEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      version: Value(version),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      clientId: clientId == null && nullToAbsent
          ? const Value.absent()
          : Value(clientId),
      clientName: Value(clientName),
      note: Value(note),
      invoiceId: invoiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceId),
    );
  }

  factory TimeEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TimeEntryRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      version: serializer.fromJson<int>(json['version']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      clientId: serializer.fromJson<String?>(json['clientId']),
      clientName: serializer.fromJson<String>(json['clientName']),
      note: serializer.fromJson<String>(json['note']),
      invoiceId: serializer.fromJson<String?>(json['invoiceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'version': serializer.toJson<int>(version),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'clientId': serializer.toJson<String?>(clientId),
      'clientName': serializer.toJson<String>(clientName),
      'note': serializer.toJson<String>(note),
      'invoiceId': serializer.toJson<String?>(invoiceId),
    };
  }

  TimeEntryRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? version,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> clientId = const Value.absent(),
    String? clientName,
    String? note,
    Value<String?> invoiceId = const Value.absent(),
  }) => TimeEntryRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    version: version ?? this.version,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    clientId: clientId.present ? clientId.value : this.clientId,
    clientName: clientName ?? this.clientName,
    note: note ?? this.note,
    invoiceId: invoiceId.present ? invoiceId.value : this.invoiceId,
  );
  TimeEntryRow copyWithCompanion(TimeEntriesCompanion data) {
    return TimeEntryRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      version: data.version.present ? data.version.value : this.version,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      clientName: data.clientName.present
          ? data.clientName.value
          : this.clientName,
      note: data.note.present ? data.note.value : this.note,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TimeEntryRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('clientId: $clientId, ')
          ..write('clientName: $clientName, ')
          ..write('note: $note, ')
          ..write('invoiceId: $invoiceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    version,
    startedAt,
    endedAt,
    clientId,
    clientName,
    note,
    invoiceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TimeEntryRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.version == this.version &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.clientId == this.clientId &&
          other.clientName == this.clientName &&
          other.note == this.note &&
          other.invoiceId == this.invoiceId);
}

class TimeEntriesCompanion extends UpdateCompanion<TimeEntryRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> version;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> clientId;
  final Value<String> clientName;
  final Value<String> note;
  final Value<String?> invoiceId;
  final Value<int> rowid;
  const TimeEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.clientId = const Value.absent(),
    this.clientName = const Value.absent(),
    this.note = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TimeEntriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.version = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.clientId = const Value.absent(),
    this.clientName = const Value.absent(),
    this.note = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       startedAt = Value(startedAt);
  static Insertable<TimeEntryRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? version,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? clientId,
    Expression<String>? clientName,
    Expression<String>? note,
    Expression<String>? invoiceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (version != null) 'version': version,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (clientId != null) 'client_id': clientId,
      if (clientName != null) 'client_name': clientName,
      if (note != null) 'note': note,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TimeEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? version,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? clientId,
    Value<String>? clientName,
    Value<String>? note,
    Value<String?>? invoiceId,
    Value<int>? rowid,
  }) {
    return TimeEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      version: version ?? this.version,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      note: note ?? this.note,
      invoiceId: invoiceId ?? this.invoiceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (clientName.present) {
      map['client_name'] = Variable<String>(clientName.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<String>(invoiceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TimeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('version: $version, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('clientId: $clientId, ')
          ..write('clientName: $clientName, ')
          ..write('note: $note, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BusinessProfilesTable businessProfiles = $BusinessProfilesTable(
    this,
  );
  late final $ClientsTable clients = $ClientsTable(this);
  late final $DocumentsTable documents = $DocumentsTable(this);
  late final $SavedItemsTable savedItems = $SavedItemsTable(this);
  late final $DocumentCountersTable documentCounters = $DocumentCountersTable(
    this,
  );
  late final $ExpensesTable expenses = $ExpensesTable(this);
  late final $TimeEntriesTable timeEntries = $TimeEntriesTable(this);
  late final Index clientsName = Index(
    'clients_name',
    'CREATE INDEX clients_name ON clients (name)',
  );
  late final Index documentsIssueDate = Index(
    'documents_issue_date',
    'CREATE INDEX documents_issue_date ON documents (issue_date)',
  );
  late final Index savedItemsDescription = Index(
    'saved_items_description',
    'CREATE INDEX saved_items_description ON saved_items (description)',
  );
  late final Index expensesSpentOn = Index(
    'expenses_spent_on',
    'CREATE INDEX expenses_spent_on ON expenses (spent_on)',
  );
  late final Index timeEntriesStartedAt = Index(
    'time_entries_started_at',
    'CREATE INDEX time_entries_started_at ON time_entries (started_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    businessProfiles,
    clients,
    documents,
    savedItems,
    documentCounters,
    expenses,
    timeEntries,
    clientsName,
    documentsIssueDate,
    savedItemsDescription,
    expensesSpentOn,
    timeEntriesStartedAt,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$BusinessProfilesTableCreateCompanionBuilder =
    BusinessProfilesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required String name,
      required String countryCode,
      required String currencyCode,
      required String trade,
      Value<String> address,
      Value<String> email,
      Value<String> phone,
      Value<bool> vatRegistered,
      Value<String> vatNumber,
      Value<int> defaultTaxRate,
      Value<int> paymentTermsDays,
      Value<int> estimateValidDays,
      Value<String> paymentDetails,
      Value<Uint8List?> logoPng,
      Value<Uint8List?> signaturePng,
      Value<String> invoiceNotes,
      Value<String> estimateNotes,
      Value<String> layout,
      Value<int> accentArgb,
      Value<String> invoicePrefix,
      Value<String> estimatePrefix,
      Value<String> creditNotePrefix,
      Value<String> paperSize,
      Value<String> iban,
      Value<String> bic,
      Value<String> vatExemptionNote,
      Value<int> withholdingBasisPoints,
      Value<bool> pricesIncludeTax,
      Value<int> mileageRateMinor,
      Value<int> rowid,
    });
typedef $$BusinessProfilesTableUpdateCompanionBuilder =
    BusinessProfilesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<String> name,
      Value<String> countryCode,
      Value<String> currencyCode,
      Value<String> trade,
      Value<String> address,
      Value<String> email,
      Value<String> phone,
      Value<bool> vatRegistered,
      Value<String> vatNumber,
      Value<int> defaultTaxRate,
      Value<int> paymentTermsDays,
      Value<int> estimateValidDays,
      Value<String> paymentDetails,
      Value<Uint8List?> logoPng,
      Value<Uint8List?> signaturePng,
      Value<String> invoiceNotes,
      Value<String> estimateNotes,
      Value<String> layout,
      Value<int> accentArgb,
      Value<String> invoicePrefix,
      Value<String> estimatePrefix,
      Value<String> creditNotePrefix,
      Value<String> paperSize,
      Value<String> iban,
      Value<String> bic,
      Value<String> vatExemptionNote,
      Value<int> withholdingBasisPoints,
      Value<bool> pricesIncludeTax,
      Value<int> mileageRateMinor,
      Value<int> rowid,
    });

class $$BusinessProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trade => $composableBuilder(
    column: $table.trade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vatRegistered => $composableBuilder(
    column: $table.vatRegistered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vatNumber => $composableBuilder(
    column: $table.vatNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultTaxRate => $composableBuilder(
    column: $table.defaultTaxRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paymentTermsDays => $composableBuilder(
    column: $table.paymentTermsDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimateValidDays => $composableBuilder(
    column: $table.estimateValidDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get logoPng => $composableBuilder(
    column: $table.logoPng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get signaturePng => $composableBuilder(
    column: $table.signaturePng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceNotes => $composableBuilder(
    column: $table.invoiceNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimateNotes => $composableBuilder(
    column: $table.estimateNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get layout => $composableBuilder(
    column: $table.layout,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accentArgb => $composableBuilder(
    column: $table.accentArgb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoicePrefix => $composableBuilder(
    column: $table.invoicePrefix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get estimatePrefix => $composableBuilder(
    column: $table.estimatePrefix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creditNotePrefix => $composableBuilder(
    column: $table.creditNotePrefix,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paperSize => $composableBuilder(
    column: $table.paperSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iban => $composableBuilder(
    column: $table.iban,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bic => $composableBuilder(
    column: $table.bic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vatExemptionNote => $composableBuilder(
    column: $table.vatExemptionNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mileageRateMinor => $composableBuilder(
    column: $table.mileageRateMinor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BusinessProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trade => $composableBuilder(
    column: $table.trade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vatRegistered => $composableBuilder(
    column: $table.vatRegistered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vatNumber => $composableBuilder(
    column: $table.vatNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultTaxRate => $composableBuilder(
    column: $table.defaultTaxRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paymentTermsDays => $composableBuilder(
    column: $table.paymentTermsDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimateValidDays => $composableBuilder(
    column: $table.estimateValidDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get logoPng => $composableBuilder(
    column: $table.logoPng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get signaturePng => $composableBuilder(
    column: $table.signaturePng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceNotes => $composableBuilder(
    column: $table.invoiceNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimateNotes => $composableBuilder(
    column: $table.estimateNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get layout => $composableBuilder(
    column: $table.layout,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accentArgb => $composableBuilder(
    column: $table.accentArgb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoicePrefix => $composableBuilder(
    column: $table.invoicePrefix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatePrefix => $composableBuilder(
    column: $table.estimatePrefix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creditNotePrefix => $composableBuilder(
    column: $table.creditNotePrefix,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paperSize => $composableBuilder(
    column: $table.paperSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iban => $composableBuilder(
    column: $table.iban,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bic => $composableBuilder(
    column: $table.bic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vatExemptionNote => $composableBuilder(
    column: $table.vatExemptionNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mileageRateMinor => $composableBuilder(
    column: $table.mileageRateMinor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BusinessProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BusinessProfilesTable> {
  $$BusinessProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get countryCode => $composableBuilder(
    column: $table.countryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get trade =>
      $composableBuilder(column: $table.trade, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<bool> get vatRegistered => $composableBuilder(
    column: $table.vatRegistered,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vatNumber =>
      $composableBuilder(column: $table.vatNumber, builder: (column) => column);

  GeneratedColumn<int> get defaultTaxRate => $composableBuilder(
    column: $table.defaultTaxRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paymentTermsDays => $composableBuilder(
    column: $table.paymentTermsDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimateValidDays => $composableBuilder(
    column: $table.estimateValidDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentDetails => $composableBuilder(
    column: $table.paymentDetails,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get logoPng =>
      $composableBuilder(column: $table.logoPng, builder: (column) => column);

  GeneratedColumn<Uint8List> get signaturePng => $composableBuilder(
    column: $table.signaturePng,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoiceNotes => $composableBuilder(
    column: $table.invoiceNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimateNotes => $composableBuilder(
    column: $table.estimateNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get layout =>
      $composableBuilder(column: $table.layout, builder: (column) => column);

  GeneratedColumn<int> get accentArgb => $composableBuilder(
    column: $table.accentArgb,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoicePrefix => $composableBuilder(
    column: $table.invoicePrefix,
    builder: (column) => column,
  );

  GeneratedColumn<String> get estimatePrefix => $composableBuilder(
    column: $table.estimatePrefix,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creditNotePrefix => $composableBuilder(
    column: $table.creditNotePrefix,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paperSize =>
      $composableBuilder(column: $table.paperSize, builder: (column) => column);

  GeneratedColumn<String> get iban =>
      $composableBuilder(column: $table.iban, builder: (column) => column);

  GeneratedColumn<String> get bic =>
      $composableBuilder(column: $table.bic, builder: (column) => column);

  GeneratedColumn<String> get vatExemptionNote => $composableBuilder(
    column: $table.vatExemptionNote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mileageRateMinor => $composableBuilder(
    column: $table.mileageRateMinor,
    builder: (column) => column,
  );
}

class $$BusinessProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessProfilesTable,
          BusinessProfileRow,
          $$BusinessProfilesTableFilterComposer,
          $$BusinessProfilesTableOrderingComposer,
          $$BusinessProfilesTableAnnotationComposer,
          $$BusinessProfilesTableCreateCompanionBuilder,
          $$BusinessProfilesTableUpdateCompanionBuilder,
          (
            BusinessProfileRow,
            BaseReferences<
              _$AppDatabase,
              $BusinessProfilesTable,
              BusinessProfileRow
            >,
          ),
          BusinessProfileRow,
          PrefetchHooks Function()
        > {
  $$BusinessProfilesTableTableManager(
    _$AppDatabase db,
    $BusinessProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BusinessProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BusinessProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BusinessProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> countryCode = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> trade = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<bool> vatRegistered = const Value.absent(),
                Value<String> vatNumber = const Value.absent(),
                Value<int> defaultTaxRate = const Value.absent(),
                Value<int> paymentTermsDays = const Value.absent(),
                Value<int> estimateValidDays = const Value.absent(),
                Value<String> paymentDetails = const Value.absent(),
                Value<Uint8List?> logoPng = const Value.absent(),
                Value<Uint8List?> signaturePng = const Value.absent(),
                Value<String> invoiceNotes = const Value.absent(),
                Value<String> estimateNotes = const Value.absent(),
                Value<String> layout = const Value.absent(),
                Value<int> accentArgb = const Value.absent(),
                Value<String> invoicePrefix = const Value.absent(),
                Value<String> estimatePrefix = const Value.absent(),
                Value<String> creditNotePrefix = const Value.absent(),
                Value<String> paperSize = const Value.absent(),
                Value<String> iban = const Value.absent(),
                Value<String> bic = const Value.absent(),
                Value<String> vatExemptionNote = const Value.absent(),
                Value<int> withholdingBasisPoints = const Value.absent(),
                Value<bool> pricesIncludeTax = const Value.absent(),
                Value<int> mileageRateMinor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                name: name,
                countryCode: countryCode,
                currencyCode: currencyCode,
                trade: trade,
                address: address,
                email: email,
                phone: phone,
                vatRegistered: vatRegistered,
                vatNumber: vatNumber,
                defaultTaxRate: defaultTaxRate,
                paymentTermsDays: paymentTermsDays,
                estimateValidDays: estimateValidDays,
                paymentDetails: paymentDetails,
                logoPng: logoPng,
                signaturePng: signaturePng,
                invoiceNotes: invoiceNotes,
                estimateNotes: estimateNotes,
                layout: layout,
                accentArgb: accentArgb,
                invoicePrefix: invoicePrefix,
                estimatePrefix: estimatePrefix,
                creditNotePrefix: creditNotePrefix,
                paperSize: paperSize,
                iban: iban,
                bic: bic,
                vatExemptionNote: vatExemptionNote,
                withholdingBasisPoints: withholdingBasisPoints,
                pricesIncludeTax: pricesIncludeTax,
                mileageRateMinor: mileageRateMinor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String name,
                required String countryCode,
                required String currencyCode,
                required String trade,
                Value<String> address = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<bool> vatRegistered = const Value.absent(),
                Value<String> vatNumber = const Value.absent(),
                Value<int> defaultTaxRate = const Value.absent(),
                Value<int> paymentTermsDays = const Value.absent(),
                Value<int> estimateValidDays = const Value.absent(),
                Value<String> paymentDetails = const Value.absent(),
                Value<Uint8List?> logoPng = const Value.absent(),
                Value<Uint8List?> signaturePng = const Value.absent(),
                Value<String> invoiceNotes = const Value.absent(),
                Value<String> estimateNotes = const Value.absent(),
                Value<String> layout = const Value.absent(),
                Value<int> accentArgb = const Value.absent(),
                Value<String> invoicePrefix = const Value.absent(),
                Value<String> estimatePrefix = const Value.absent(),
                Value<String> creditNotePrefix = const Value.absent(),
                Value<String> paperSize = const Value.absent(),
                Value<String> iban = const Value.absent(),
                Value<String> bic = const Value.absent(),
                Value<String> vatExemptionNote = const Value.absent(),
                Value<int> withholdingBasisPoints = const Value.absent(),
                Value<bool> pricesIncludeTax = const Value.absent(),
                Value<int> mileageRateMinor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BusinessProfilesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                name: name,
                countryCode: countryCode,
                currencyCode: currencyCode,
                trade: trade,
                address: address,
                email: email,
                phone: phone,
                vatRegistered: vatRegistered,
                vatNumber: vatNumber,
                defaultTaxRate: defaultTaxRate,
                paymentTermsDays: paymentTermsDays,
                estimateValidDays: estimateValidDays,
                paymentDetails: paymentDetails,
                logoPng: logoPng,
                signaturePng: signaturePng,
                invoiceNotes: invoiceNotes,
                estimateNotes: estimateNotes,
                layout: layout,
                accentArgb: accentArgb,
                invoicePrefix: invoicePrefix,
                estimatePrefix: estimatePrefix,
                creditNotePrefix: creditNotePrefix,
                paperSize: paperSize,
                iban: iban,
                bic: bic,
                vatExemptionNote: vatExemptionNote,
                withholdingBasisPoints: withholdingBasisPoints,
                pricesIncludeTax: pricesIncludeTax,
                mileageRateMinor: mileageRateMinor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BusinessProfilesTable, BusinessProfileRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $BusinessProfilesTable,
                    BusinessProfileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BusinessProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessProfilesTable,
      BusinessProfileRow,
      $$BusinessProfilesTableFilterComposer,
      $$BusinessProfilesTableOrderingComposer,
      $$BusinessProfilesTableAnnotationComposer,
      $$BusinessProfilesTableCreateCompanionBuilder,
      $$BusinessProfilesTableUpdateCompanionBuilder,
      (
        BusinessProfileRow,
        BaseReferences<
          _$AppDatabase,
          $BusinessProfilesTable,
          BusinessProfileRow
        >,
      ),
      BusinessProfileRow,
      PrefetchHooks Function()
    >;
typedef $$ClientsTableCreateCompanionBuilder = ClientsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  required String name,
  Value<String> email,
  Value<String> phone,
  Value<String> address,
  Value<String> vatNumber,
  Value<int> rowid,
});
typedef $$ClientsTableUpdateCompanionBuilder = ClientsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  Value<String> name,
  Value<String> email,
  Value<String> phone,
  Value<String> address,
  Value<String> vatNumber,
  Value<int> rowid,
});

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vatNumber => $composableBuilder(
    column: $table.vatNumber,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vatNumber => $composableBuilder(
    column: $table.vatNumber,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get vatNumber =>
      $composableBuilder(column: $table.vatNumber, builder: (column) => column);
}

class $$ClientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientsTable,
          ClientRow,
          $$ClientsTableFilterComposer,
          $$ClientsTableOrderingComposer,
          $$ClientsTableAnnotationComposer,
          $$ClientsTableCreateCompanionBuilder,
          $$ClientsTableUpdateCompanionBuilder,
          (ClientRow, BaseReferences<_$AppDatabase, $ClientsTable, ClientRow>),
          ClientRow,
          PrefetchHooks Function()
        > {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> vatNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                name: name,
                email: email,
                phone: phone,
                address: address,
                vatNumber: vatNumber,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String name,
                Value<String> email = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> vatNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                name: name,
                email: email,
                phone: phone,
                address: address,
                vatNumber: vatNumber,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClientsTable, ClientRow>(table),
                  BaseReferences<_$AppDatabase, $ClientsTable, ClientRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientsTable,
      ClientRow,
      $$ClientsTableFilterComposer,
      $$ClientsTableOrderingComposer,
      $$ClientsTableAnnotationComposer,
      $$ClientsTableCreateCompanionBuilder,
      $$ClientsTableUpdateCompanionBuilder,
      (ClientRow, BaseReferences<_$AppDatabase, $ClientsTable, ClientRow>),
      ClientRow,
      PrefetchHooks Function()
    >;
typedef $$DocumentsTableCreateCompanionBuilder = DocumentsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  required String kind,
  required String number,
  required String status,
  required DateTime issueDate,
  required DateTime dueDate,
  required String currencyCode,
  required String linesJson,
  Value<String?> clientId,
  Value<String> clientName,
  Value<String> clientAddress,
  Value<String> clientVatNumber,
  Value<String> notes,
  Value<int> depositPercent,
  Value<int> discountBasisPoints,
  Value<int> withholdingBasisPoints,
  Value<bool> pricesIncludeTax,
  Value<String?> sourceEstimateId,
  Value<DateTime?> paidAt,
  Value<String> paymentsJson,
  Value<int> repeatMonths,
  Value<DateTime?> nextRepeatOn,
  Value<String> reference,
  Value<Uint8List?> acceptedSignaturePng,
  Value<String> acceptedBy,
  Value<DateTime?> acceptedAt,
  Value<int> rowid,
});
typedef $$DocumentsTableUpdateCompanionBuilder = DocumentsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  Value<String> kind,
  Value<String> number,
  Value<String> status,
  Value<DateTime> issueDate,
  Value<DateTime> dueDate,
  Value<String> currencyCode,
  Value<String> linesJson,
  Value<String?> clientId,
  Value<String> clientName,
  Value<String> clientAddress,
  Value<String> clientVatNumber,
  Value<String> notes,
  Value<int> depositPercent,
  Value<int> discountBasisPoints,
  Value<int> withholdingBasisPoints,
  Value<bool> pricesIncludeTax,
  Value<String?> sourceEstimateId,
  Value<DateTime?> paidAt,
  Value<String> paymentsJson,
  Value<int> repeatMonths,
  Value<DateTime?> nextRepeatOn,
  Value<String> reference,
  Value<Uint8List?> acceptedSignaturePng,
  Value<String> acceptedBy,
  Value<DateTime?> acceptedAt,
  Value<int> rowid,
});

class $$DocumentsTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linesJson => $composableBuilder(
    column: $table.linesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientAddress => $composableBuilder(
    column: $table.clientAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientVatNumber => $composableBuilder(
    column: $table.clientVatNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depositPercent => $composableBuilder(
    column: $table.depositPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountBasisPoints => $composableBuilder(
    column: $table.discountBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceEstimateId => $composableBuilder(
    column: $table.sourceEstimateId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentsJson => $composableBuilder(
    column: $table.paymentsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatMonths => $composableBuilder(
    column: $table.repeatMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextRepeatOn => $composableBuilder(
    column: $table.nextRepeatOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get acceptedSignaturePng => $composableBuilder(
    column: $table.acceptedSignaturePng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acceptedBy => $composableBuilder(
    column: $table.acceptedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DocumentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get number => $composableBuilder(
    column: $table.number,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issueDate => $composableBuilder(
    column: $table.issueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linesJson => $composableBuilder(
    column: $table.linesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientAddress => $composableBuilder(
    column: $table.clientAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientVatNumber => $composableBuilder(
    column: $table.clientVatNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depositPercent => $composableBuilder(
    column: $table.depositPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountBasisPoints => $composableBuilder(
    column: $table.discountBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceEstimateId => $composableBuilder(
    column: $table.sourceEstimateId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentsJson => $composableBuilder(
    column: $table.paymentsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatMonths => $composableBuilder(
    column: $table.repeatMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextRepeatOn => $composableBuilder(
    column: $table.nextRepeatOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get acceptedSignaturePng => $composableBuilder(
    column: $table.acceptedSignaturePng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acceptedBy => $composableBuilder(
    column: $table.acceptedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentsTable> {
  $$DocumentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get number =>
      $composableBuilder(column: $table.number, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get issueDate =>
      $composableBuilder(column: $table.issueDate, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linesJson =>
      $composableBuilder(column: $table.linesJson, builder: (column) => column);

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientAddress => $composableBuilder(
    column: $table.clientAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientVatNumber => $composableBuilder(
    column: $table.clientVatNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get depositPercent => $composableBuilder(
    column: $table.depositPercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountBasisPoints => $composableBuilder(
    column: $table.discountBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<int> get withholdingBasisPoints => $composableBuilder(
    column: $table.withholdingBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pricesIncludeTax => $composableBuilder(
    column: $table.pricesIncludeTax,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceEstimateId => $composableBuilder(
    column: $table.sourceEstimateId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get paymentsJson => $composableBuilder(
    column: $table.paymentsJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatMonths => $composableBuilder(
    column: $table.repeatMonths,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextRepeatOn => $composableBuilder(
    column: $table.nextRepeatOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<Uint8List> get acceptedSignaturePng => $composableBuilder(
    column: $table.acceptedSignaturePng,
    builder: (column) => column,
  );

  GeneratedColumn<String> get acceptedBy => $composableBuilder(
    column: $table.acceptedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get acceptedAt => $composableBuilder(
    column: $table.acceptedAt,
    builder: (column) => column,
  );
}

class $$DocumentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentsTable,
          DocumentRow,
          $$DocumentsTableFilterComposer,
          $$DocumentsTableOrderingComposer,
          $$DocumentsTableAnnotationComposer,
          $$DocumentsTableCreateCompanionBuilder,
          $$DocumentsTableUpdateCompanionBuilder,
          (
            DocumentRow,
            BaseReferences<_$AppDatabase, $DocumentsTable, DocumentRow>,
          ),
          DocumentRow,
          PrefetchHooks Function()
        > {
  $$DocumentsTableTableManager(_$AppDatabase db, $DocumentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> number = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> issueDate = const Value.absent(),
                Value<DateTime> dueDate = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> linesJson = const Value.absent(),
                Value<String?> clientId = const Value.absent(),
                Value<String> clientName = const Value.absent(),
                Value<String> clientAddress = const Value.absent(),
                Value<String> clientVatNumber = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> depositPercent = const Value.absent(),
                Value<int> discountBasisPoints = const Value.absent(),
                Value<int> withholdingBasisPoints = const Value.absent(),
                Value<bool> pricesIncludeTax = const Value.absent(),
                Value<String?> sourceEstimateId = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
                Value<String> paymentsJson = const Value.absent(),
                Value<int> repeatMonths = const Value.absent(),
                Value<DateTime?> nextRepeatOn = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<Uint8List?> acceptedSignaturePng = const Value.absent(),
                Value<String> acceptedBy = const Value.absent(),
                Value<DateTime?> acceptedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                kind: kind,
                number: number,
                status: status,
                issueDate: issueDate,
                dueDate: dueDate,
                currencyCode: currencyCode,
                linesJson: linesJson,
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
                paidAt: paidAt,
                paymentsJson: paymentsJson,
                repeatMonths: repeatMonths,
                nextRepeatOn: nextRepeatOn,
                reference: reference,
                acceptedSignaturePng: acceptedSignaturePng,
                acceptedBy: acceptedBy,
                acceptedAt: acceptedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String kind,
                required String number,
                required String status,
                required DateTime issueDate,
                required DateTime dueDate,
                required String currencyCode,
                required String linesJson,
                Value<String?> clientId = const Value.absent(),
                Value<String> clientName = const Value.absent(),
                Value<String> clientAddress = const Value.absent(),
                Value<String> clientVatNumber = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> depositPercent = const Value.absent(),
                Value<int> discountBasisPoints = const Value.absent(),
                Value<int> withholdingBasisPoints = const Value.absent(),
                Value<bool> pricesIncludeTax = const Value.absent(),
                Value<String?> sourceEstimateId = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
                Value<String> paymentsJson = const Value.absent(),
                Value<int> repeatMonths = const Value.absent(),
                Value<DateTime?> nextRepeatOn = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<Uint8List?> acceptedSignaturePng = const Value.absent(),
                Value<String> acceptedBy = const Value.absent(),
                Value<DateTime?> acceptedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                kind: kind,
                number: number,
                status: status,
                issueDate: issueDate,
                dueDate: dueDate,
                currencyCode: currencyCode,
                linesJson: linesJson,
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
                paidAt: paidAt,
                paymentsJson: paymentsJson,
                repeatMonths: repeatMonths,
                nextRepeatOn: nextRepeatOn,
                reference: reference,
                acceptedSignaturePng: acceptedSignaturePng,
                acceptedBy: acceptedBy,
                acceptedAt: acceptedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentsTable, DocumentRow>(table),
                  BaseReferences<_$AppDatabase, $DocumentsTable, DocumentRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DocumentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentsTable,
      DocumentRow,
      $$DocumentsTableFilterComposer,
      $$DocumentsTableOrderingComposer,
      $$DocumentsTableAnnotationComposer,
      $$DocumentsTableCreateCompanionBuilder,
      $$DocumentsTableUpdateCompanionBuilder,
      (
        DocumentRow,
        BaseReferences<_$AppDatabase, $DocumentsTable, DocumentRow>,
      ),
      DocumentRow,
      PrefetchHooks Function()
    >;
typedef $$SavedItemsTableCreateCompanionBuilder = SavedItemsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  required String description,
  required int unitPriceMinor,
  Value<String> unit,
  Value<int> rowid,
});
typedef $$SavedItemsTableUpdateCompanionBuilder = SavedItemsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  Value<String> description,
  Value<int> unitPriceMinor,
  Value<String> unit,
  Value<int> rowid,
});

class $$SavedItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SavedItemsTable> {
  $$SavedItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedItemsTable> {
  $$SavedItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedItemsTable> {
  $$SavedItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unitPriceMinor => $composableBuilder(
    column: $table.unitPriceMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);
}

class $$SavedItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedItemsTable,
          SavedItemRow,
          $$SavedItemsTableFilterComposer,
          $$SavedItemsTableOrderingComposer,
          $$SavedItemsTableAnnotationComposer,
          $$SavedItemsTableCreateCompanionBuilder,
          $$SavedItemsTableUpdateCompanionBuilder,
          (
            SavedItemRow,
            BaseReferences<_$AppDatabase, $SavedItemsTable, SavedItemRow>,
          ),
          SavedItemRow,
          PrefetchHooks Function()
        > {
  $$SavedItemsTableTableManager(_$AppDatabase db, $SavedItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> unitPriceMinor = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedItemsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                description: description,
                unitPriceMinor: unitPriceMinor,
                unit: unit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required String description,
                required int unitPriceMinor,
                Value<String> unit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedItemsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                description: description,
                unitPriceMinor: unitPriceMinor,
                unit: unit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedItemsTable, SavedItemRow>(table),
                  BaseReferences<_$AppDatabase, $SavedItemsTable, SavedItemRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedItemsTable,
      SavedItemRow,
      $$SavedItemsTableFilterComposer,
      $$SavedItemsTableOrderingComposer,
      $$SavedItemsTableAnnotationComposer,
      $$SavedItemsTableCreateCompanionBuilder,
      $$SavedItemsTableUpdateCompanionBuilder,
      (
        SavedItemRow,
        BaseReferences<_$AppDatabase, $SavedItemsTable, SavedItemRow>,
      ),
      SavedItemRow,
      PrefetchHooks Function()
    >;
typedef $$DocumentCountersTableCreateCompanionBuilder =
    DocumentCountersCompanion Function({
      required String kind,
      required int year,
      required int lastSequence,
      Value<int> rowid,
    });
typedef $$DocumentCountersTableUpdateCompanionBuilder =
    DocumentCountersCompanion Function({
      Value<String> kind,
      Value<int> year,
      Value<int> lastSequence,
      Value<int> rowid,
    });

class $$DocumentCountersTableFilterComposer
    extends Composer<_$AppDatabase, $DocumentCountersTable> {
  $$DocumentCountersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSequence => $composableBuilder(
    column: $table.lastSequence,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DocumentCountersTableOrderingComposer
    extends Composer<_$AppDatabase, $DocumentCountersTable> {
  $$DocumentCountersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSequence => $composableBuilder(
    column: $table.lastSequence,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DocumentCountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $DocumentCountersTable> {
  $$DocumentCountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get lastSequence => $composableBuilder(
    column: $table.lastSequence,
    builder: (column) => column,
  );
}

class $$DocumentCountersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DocumentCountersTable,
          DocumentCounterRow,
          $$DocumentCountersTableFilterComposer,
          $$DocumentCountersTableOrderingComposer,
          $$DocumentCountersTableAnnotationComposer,
          $$DocumentCountersTableCreateCompanionBuilder,
          $$DocumentCountersTableUpdateCompanionBuilder,
          (
            DocumentCounterRow,
            BaseReferences<
              _$AppDatabase,
              $DocumentCountersTable,
              DocumentCounterRow
            >,
          ),
          DocumentCounterRow,
          PrefetchHooks Function()
        > {
  $$DocumentCountersTableTableManager(
    _$AppDatabase db,
    $DocumentCountersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DocumentCountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DocumentCountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DocumentCountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kind = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> lastSequence = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DocumentCountersCompanion(
                kind: kind,
                year: year,
                lastSequence: lastSequence,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kind,
                required int year,
                required int lastSequence,
                Value<int> rowid = const Value.absent(),
              }) => DocumentCountersCompanion.insert(
                kind: kind,
                year: year,
                lastSequence: lastSequence,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DocumentCountersTable, DocumentCounterRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $DocumentCountersTable,
                    DocumentCounterRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DocumentCountersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DocumentCountersTable,
      DocumentCounterRow,
      $$DocumentCountersTableFilterComposer,
      $$DocumentCountersTableOrderingComposer,
      $$DocumentCountersTableAnnotationComposer,
      $$DocumentCountersTableCreateCompanionBuilder,
      $$DocumentCountersTableUpdateCompanionBuilder,
      (
        DocumentCounterRow,
        BaseReferences<
          _$AppDatabase,
          $DocumentCountersTable,
          DocumentCounterRow
        >,
      ),
      DocumentCounterRow,
      PrefetchHooks Function()
    >;
typedef $$ExpensesTableCreateCompanionBuilder = ExpensesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  required DateTime spentOn,
  required String category,
  required int amountMinor,
  Value<int> vatMinor,
  required String currencyCode,
  Value<String> supplier,
  Value<String> description,
  Value<Uint8List?> receiptJpg,
  Value<int> distanceMilli,
  Value<int> rowid,
});
typedef $$ExpensesTableUpdateCompanionBuilder = ExpensesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> version,
  Value<DateTime> spentOn,
  Value<String> category,
  Value<int> amountMinor,
  Value<int> vatMinor,
  Value<String> currencyCode,
  Value<String> supplier,
  Value<String> description,
  Value<Uint8List?> receiptJpg,
  Value<int> distanceMilli,
  Value<int> rowid,
});

class $$ExpensesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get spentOn => $composableBuilder(
    column: $table.spentOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vatMinor => $composableBuilder(
    column: $table.vatMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get receiptJpg => $composableBuilder(
    column: $table.receiptJpg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceMilli => $composableBuilder(
    column: $table.distanceMilli,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExpensesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get spentOn => $composableBuilder(
    column: $table.spentOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vatMinor => $composableBuilder(
    column: $table.vatMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supplier => $composableBuilder(
    column: $table.supplier,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get receiptJpg => $composableBuilder(
    column: $table.receiptJpg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMilli => $composableBuilder(
    column: $table.distanceMilli,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExpensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpensesTable> {
  $$ExpensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get spentOn =>
      $composableBuilder(column: $table.spentOn, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get vatMinor =>
      $composableBuilder(column: $table.vatMinor, builder: (column) => column);

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get supplier =>
      $composableBuilder(column: $table.supplier, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<Uint8List> get receiptJpg => $composableBuilder(
    column: $table.receiptJpg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distanceMilli => $composableBuilder(
    column: $table.distanceMilli,
    builder: (column) => column,
  );
}

class $$ExpensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExpensesTable,
          ExpenseRow,
          $$ExpensesTableFilterComposer,
          $$ExpensesTableOrderingComposer,
          $$ExpensesTableAnnotationComposer,
          $$ExpensesTableCreateCompanionBuilder,
          $$ExpensesTableUpdateCompanionBuilder,
          (
            ExpenseRow,
            BaseReferences<_$AppDatabase, $ExpensesTable, ExpenseRow>,
          ),
          ExpenseRow,
          PrefetchHooks Function()
        > {
  $$ExpensesTableTableManager(_$AppDatabase db, $ExpensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> spentOn = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> amountMinor = const Value.absent(),
                Value<int> vatMinor = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String> supplier = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<Uint8List?> receiptJpg = const Value.absent(),
                Value<int> distanceMilli = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                spentOn: spentOn,
                category: category,
                amountMinor: amountMinor,
                vatMinor: vatMinor,
                currencyCode: currencyCode,
                supplier: supplier,
                description: description,
                receiptJpg: receiptJpg,
                distanceMilli: distanceMilli,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime spentOn,
                required String category,
                required int amountMinor,
                Value<int> vatMinor = const Value.absent(),
                required String currencyCode,
                Value<String> supplier = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<Uint8List?> receiptJpg = const Value.absent(),
                Value<int> distanceMilli = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExpensesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                spentOn: spentOn,
                category: category,
                amountMinor: amountMinor,
                vatMinor: vatMinor,
                currencyCode: currencyCode,
                supplier: supplier,
                description: description,
                receiptJpg: receiptJpg,
                distanceMilli: distanceMilli,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExpensesTable, ExpenseRow>(table),
                  BaseReferences<_$AppDatabase, $ExpensesTable, ExpenseRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExpensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExpensesTable,
      ExpenseRow,
      $$ExpensesTableFilterComposer,
      $$ExpensesTableOrderingComposer,
      $$ExpensesTableAnnotationComposer,
      $$ExpensesTableCreateCompanionBuilder,
      $$ExpensesTableUpdateCompanionBuilder,
      (ExpenseRow, BaseReferences<_$AppDatabase, $ExpensesTable, ExpenseRow>),
      ExpenseRow,
      PrefetchHooks Function()
    >;
typedef $$TimeEntriesTableCreateCompanionBuilder =
    TimeEntriesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> clientId,
      Value<String> clientName,
      Value<String> note,
      Value<String?> invoiceId,
      Value<int> rowid,
    });
typedef $$TimeEntriesTableUpdateCompanionBuilder =
    TimeEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> version,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> clientId,
      Value<String> clientName,
      Value<String> note,
      Value<String?> invoiceId,
      Value<int> rowid,
    });

class $$TimeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TimeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TimeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TimeEntriesTable> {
  $$TimeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<String> get clientName => $composableBuilder(
    column: $table.clientName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);
}

class $$TimeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TimeEntriesTable,
          TimeEntryRow,
          $$TimeEntriesTableFilterComposer,
          $$TimeEntriesTableOrderingComposer,
          $$TimeEntriesTableAnnotationComposer,
          $$TimeEntriesTableCreateCompanionBuilder,
          $$TimeEntriesTableUpdateCompanionBuilder,
          (
            TimeEntryRow,
            BaseReferences<_$AppDatabase, $TimeEntriesTable, TimeEntryRow>,
          ),
          TimeEntryRow,
          PrefetchHooks Function()
        > {
  $$TimeEntriesTableTableManager(_$AppDatabase db, $TimeEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TimeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TimeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TimeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> clientId = const Value.absent(),
                Value<String> clientName = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> invoiceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeEntriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                startedAt: startedAt,
                endedAt: endedAt,
                clientId: clientId,
                clientName: clientName,
                note: note,
                invoiceId: invoiceId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> version = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> clientId = const Value.absent(),
                Value<String> clientName = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> invoiceId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TimeEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                version: version,
                startedAt: startedAt,
                endedAt: endedAt,
                clientId: clientId,
                clientName: clientName,
                note: note,
                invoiceId: invoiceId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TimeEntriesTable, TimeEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TimeEntriesTable,
                    TimeEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TimeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TimeEntriesTable,
      TimeEntryRow,
      $$TimeEntriesTableFilterComposer,
      $$TimeEntriesTableOrderingComposer,
      $$TimeEntriesTableAnnotationComposer,
      $$TimeEntriesTableCreateCompanionBuilder,
      $$TimeEntriesTableUpdateCompanionBuilder,
      (
        TimeEntryRow,
        BaseReferences<_$AppDatabase, $TimeEntriesTable, TimeEntryRow>,
      ),
      TimeEntryRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BusinessProfilesTableTableManager get businessProfiles =>
      $$BusinessProfilesTableTableManager(_db, _db.businessProfiles);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
  $$DocumentsTableTableManager get documents =>
      $$DocumentsTableTableManager(_db, _db.documents);
  $$SavedItemsTableTableManager get savedItems =>
      $$SavedItemsTableTableManager(_db, _db.savedItems);
  $$DocumentCountersTableTableManager get documentCounters =>
      $$DocumentCountersTableTableManager(_db, _db.documentCounters);
  $$ExpensesTableTableManager get expenses =>
      $$ExpensesTableTableManager(_db, _db.expenses);
  $$TimeEntriesTableTableManager get timeEntries =>
      $$TimeEntriesTableTableManager(_db, _db.timeEntries);
}
