import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/line_item.dart';

/// The machine-readable copy of an invoice that goes inside its PDF:
/// a Cross Industry Invoice (UN/CEFACT CII D16B) in the EN 16931 profile,
/// which is what Factur-X (France) and ZUGFeRD 2 (Germany) carry. The
/// client's accounting software reads it, so nobody retypes the invoice.
///
/// Built from what the app already knows; nothing leaves the phone.
abstract final class FacturX {
  /// Name the standard gives the embedded file.
  static const fileName = 'factur-x.xml';

  /// Value for the PDF's XMP metadata (`fx:ConformanceLevel`).
  static const conformanceLevel = 'EN 16931';

  /// Factur-X / ZUGFeRD XMP namespace.
  static const xmpNamespace =
      'urn:factur-x:pdfa:CrossIndustryDocument:invoice:1p0#';

  static const _guideline = 'urn:cen.eu:en16931:2017';

  static const _uncefact = 'urn:un:unece:uncefact:data:standard';
  static const _namespaces = {
    'rsm': '$_uncefact:CrossIndustryInvoice:100',
    'ram': '$_uncefact:ReusableAggregateBusinessInformationEntity:100',
    'qdt': '$_uncefact:QualifiedDataType:100',
    'udt': '$_uncefact:UnqualifiedDataType:100',
  };

  /// Estimates are offers, not invoices: they get no e-invoice. Nor do
  /// invoices with withheld income tax (Spain's IRPF): EN 16931 has no place
  /// for it, and Spain uses its own e-invoice format. Nor prices that
  /// include VAT: those are for consumers, and EN 16931 lines are net.
  static bool appliesTo(Document document) =>
      document.kind != DocumentKind.estimate &&
      document.withholdingBasisPoints == 0 &&
      !document.pricesIncludeTax;

  static String build({
    required Document document,
    required BusinessProfile profile,
  }) {
    final currency = document.currencyCode;
    final totals = document.totals;
    final seller = profile.countryCode.toUpperCase();
    final buyerVat = document.clientVatNumber.replaceAll(' ', '').trim();
    final buyerCountry = countryOfVatNumber(buyerVat) ?? seller;
    final reverseCharge =
        profile.vatRegistered && buyerVat.isNotEmpty && buyerCountry != seller;

    String category(int rate) {
      if (rate > 0) return 'S';
      if (!profile.vatRegistered) return 'E';
      return reverseCharge ? 'AE' : 'Z';
    }

    String? exemptionReason(String category) => switch (category) {
      'E' => _orDefault(profile.vatExemptionText, 'VAT exempt'),
      'AE' => 'Reverse charge',
      _ => null,
    };

    final out = StringBuffer()
      ..write('<?xml version="1.0" encoding="UTF-8"?>\n')
      ..write('<rsm:CrossIndustryInvoice')
      ..writeAll(_namespaces.entries.map((n) => ' xmlns:${n.key}="${n.value}"'))
      ..write('>')
      ..write('<rsm:ExchangedDocumentContext>')
      ..write('<ram:GuidelineSpecifiedDocumentContextParameter>')
      ..write('<ram:ID>$_guideline</ram:ID>')
      ..write('</ram:GuidelineSpecifiedDocumentContextParameter>')
      ..write('</rsm:ExchangedDocumentContext>')
      ..write('<rsm:ExchangedDocument>')
      ..write('<ram:ID>${escapeXml(document.number)}</ram:ID>')
      ..write(
        '<ram:TypeCode>${document.isCreditNote ? 381 : 380}</ram:TypeCode>',
      )
      ..write('<ram:IssueDateTime>${_date(document.issueDate)}')
      ..write('</ram:IssueDateTime>');
    if (document.notes.trim().isNotEmpty) {
      out.write(
        '<ram:IncludedNote><ram:Content>${escapeXml(document.notes.trim())}'
        '</ram:Content></ram:IncludedNote>',
      );
    }
    out
      ..write('</rsm:ExchangedDocument>')
      ..write('<rsm:SupplyChainTradeTransaction>');

    // Lines.
    for (final (i, line) in document.lines.indexed) {
      final cat = category(line.taxRateBasisPoints);
      out
        ..write('<ram:IncludedSupplyChainTradeLineItem>')
        ..write('<ram:AssociatedDocumentLineDocument>')
        ..write('<ram:LineID>${i + 1}</ram:LineID>')
        ..write('</ram:AssociatedDocumentLineDocument>')
        ..write('<ram:SpecifiedTradeProduct>')
        ..write('<ram:Name>${escapeXml(_orDefault(line.description, '-'))}')
        ..write('</ram:Name></ram:SpecifiedTradeProduct>')
        ..write('<ram:SpecifiedLineTradeAgreement>')
        ..write('<ram:NetPriceProductTradePrice>')
        ..write('<ram:ChargeAmount>${_amount(line.unitPriceMinor)}')
        ..write('</ram:ChargeAmount></ram:NetPriceProductTradePrice>')
        ..write('</ram:SpecifiedLineTradeAgreement>')
        ..write('<ram:SpecifiedLineTradeDelivery>')
        ..write('<ram:BilledQuantity unitCode="${unitCode(line.unit)}">')
        ..write('${_quantity(line.quantityMilli)}</ram:BilledQuantity>')
        ..write('</ram:SpecifiedLineTradeDelivery>')
        ..write('<ram:SpecifiedLineTradeSettlement>')
        ..write(_lineTax(cat, line.taxRateBasisPoints));
      if (line.discountMinor != 0) {
        out
          ..write('<ram:SpecifiedTradeAllowanceCharge>')
          ..write(_indicator(charge: false))
          ..write('<ram:ActualAmount>${_amount(line.discountMinor)}')
          ..write('</ram:ActualAmount>')
          ..write('<ram:Reason>Discount</ram:Reason>')
          ..write('</ram:SpecifiedTradeAllowanceCharge>');
      }
      out
        ..write('<ram:SpecifiedTradeSettlementLineMonetarySummation>')
        ..write('<ram:LineTotalAmount>${_amount(line.netMinor)}')
        ..write('</ram:LineTotalAmount>')
        ..write('</ram:SpecifiedTradeSettlementLineMonetarySummation>')
        ..write('</ram:SpecifiedLineTradeSettlement>')
        ..write('</ram:IncludedSupplyChainTradeLineItem>');
    }

    // Parties.
    out.write('<ram:ApplicableHeaderTradeAgreement>');
    if (document.reference.trim().isNotEmpty) {
      out.write(
        '<ram:BuyerReference>${escapeXml(document.reference.trim())}'
        '</ram:BuyerReference>',
      );
    }
    out
      ..write('<ram:SellerTradeParty>')
      ..write('<ram:Name>${escapeXml(profile.name.trim())}</ram:Name>')
      ..write(_sellerContact(profile))
      ..write(_address(profile.address, seller));
    if (profile.email.trim().isNotEmpty) {
      out.write(
        '<ram:URIUniversalCommunication><ram:URIID schemeID="EM">'
        '${escapeXml(profile.email.trim())}'
        '</ram:URIID></ram:URIUniversalCommunication>',
      );
    }
    final sellerVat = profile.vatNumber.replaceAll(' ', '').trim();
    if (sellerVat.isNotEmpty) {
      // A VAT number starts with its country code; anything else is the
      // local tax number (e.g. a German Steuernummer).
      final scheme = countryOfVatNumber(sellerVat) != null ? 'VA' : 'FC';
      out.write(_taxRegistration(scheme, sellerVat));
    }
    out
      ..write('</ram:SellerTradeParty>')
      ..write('<ram:BuyerTradeParty>')
      ..write(
        '<ram:Name>${escapeXml(_orDefault(document.clientName, '-'))}</ram:Name>',
      )
      ..write(_address(document.clientAddress, buyerCountry));
    if (buyerVat.isNotEmpty && countryOfVatNumber(buyerVat) != null) {
      out.write(_taxRegistration('VA', buyerVat));
    }
    out
      ..write('</ram:BuyerTradeParty>')
      ..write('</ram:ApplicableHeaderTradeAgreement>')
      // The app has no separate service date, so the work is dated on the
      // issue date (the usual reading when an invoice names no other).
      ..write('<ram:ApplicableHeaderTradeDelivery>')
      ..write('<ram:ActualDeliverySupplyChainEvent><ram:OccurrenceDateTime>')
      ..write(_date(document.issueDate))
      ..write('</ram:OccurrenceDateTime></ram:ActualDeliverySupplyChainEvent>')
      ..write('</ram:ApplicableHeaderTradeDelivery>')
      // Settlement.
      ..write('<ram:ApplicableHeaderTradeSettlement>')
      ..write('<ram:PaymentReference>${escapeXml(document.number)}')
      ..write('</ram:PaymentReference>')
      ..write('<ram:InvoiceCurrencyCode>$currency</ram:InvoiceCurrencyCode>');
    final iban = profile.iban.replaceAll(' ', '').toUpperCase();
    if (iban.isNotEmpty && !document.isCreditNote) {
      out
        ..write('<ram:SpecifiedTradeSettlementPaymentMeans>')
        ..write('<ram:TypeCode>58</ram:TypeCode>')
        ..write('<ram:PayeePartyCreditorFinancialAccount>')
        ..write('<ram:IBANID>${escapeXml(iban)}</ram:IBANID>')
        ..write('</ram:PayeePartyCreditorFinancialAccount>');
      final bic = profile.bic.replaceAll(' ', '').toUpperCase();
      if (bic.isNotEmpty) {
        out
          ..write('<ram:PayeeSpecifiedCreditorFinancialInstitution>')
          ..write('<ram:BICID>${escapeXml(bic)}</ram:BICID>')
          ..write('</ram:PayeeSpecifiedCreditorFinancialInstitution>');
      }
      out.write('</ram:SpecifiedTradeSettlementPaymentMeans>');
    }
    for (final t in totals.taxLines) {
      final cat = category(t.rateBasisPoints);
      out
        ..write('<ram:ApplicableTradeTax>')
        ..write('<ram:CalculatedAmount>${_amount(t.taxMinor)}')
        ..write('</ram:CalculatedAmount>')
        ..write('<ram:TypeCode>VAT</ram:TypeCode>');
      if (exemptionReason(cat) case final reason?) {
        out.write(
          '<ram:ExemptionReason>${escapeXml(reason)}</ram:ExemptionReason>',
        );
      }
      out
        ..write('<ram:BasisAmount>${_amount(t.baseMinor)}</ram:BasisAmount>')
        ..write('<ram:CategoryCode>$cat</ram:CategoryCode>')
        ..write('<ram:RateApplicablePercent>${_rate(t.rateBasisPoints)}')
        ..write('</ram:RateApplicablePercent>')
        ..write('</ram:ApplicableTradeTax>');
    }
    // The whole-document discount, split by VAT rate as the rules ask.
    if (document.discountBasisPoints > 0) {
      final grossByRate = <int, int>{};
      for (final line in document.lines) {
        grossByRate.update(
          line.taxRateBasisPoints,
          (sum) => sum + line.netMinor,
          ifAbsent: () => line.netMinor,
        );
      }
      for (final t in totals.taxLines) {
        final off = (grossByRate[t.rateBasisPoints] ?? 0) - t.baseMinor;
        if (off == 0) continue;
        out
          ..write('<ram:SpecifiedTradeAllowanceCharge>')
          ..write(_indicator(charge: false))
          ..write('<ram:ActualAmount>${_amount(off)}</ram:ActualAmount>')
          ..write('<ram:Reason>Discount</ram:Reason>')
          ..write('<ram:CategoryTradeTax>')
          ..write('<ram:TypeCode>VAT</ram:TypeCode>')
          ..write('<ram:CategoryCode>${category(t.rateBasisPoints)}')
          ..write('</ram:CategoryCode>')
          ..write('<ram:RateApplicablePercent>${_rate(t.rateBasisPoints)}')
          ..write('</ram:RateApplicablePercent>')
          ..write('</ram:CategoryTradeTax>')
          ..write('</ram:SpecifiedTradeAllowanceCharge>');
      }
    }
    if (document.isInvoice) {
      out
        ..write('<ram:SpecifiedTradePaymentTerms>')
        ..write('<ram:DueDateDateTime>${_date(document.dueDate)}')
        ..write('</ram:DueDateDateTime>')
        ..write('</ram:SpecifiedTradePaymentTerms>');
    }
    final total = totals.totalMinor;
    final prepaid = document.isInvoice
        ? document.paidMinor.clamp(0, total < 0 ? 0 : total)
        : 0;
    out
      ..write('<ram:SpecifiedTradeSettlementHeaderMonetarySummation>')
      ..write('<ram:LineTotalAmount>${_amount(totals.subtotalMinor)}')
      ..write('</ram:LineTotalAmount>')
      ..write('<ram:ChargeTotalAmount>0.00</ram:ChargeTotalAmount>')
      ..write('<ram:AllowanceTotalAmount>${_amount(totals.discountMinor)}')
      ..write('</ram:AllowanceTotalAmount>')
      ..write('<ram:TaxBasisTotalAmount>${_amount(totals.netMinor)}')
      ..write('</ram:TaxBasisTotalAmount>')
      ..write('<ram:TaxTotalAmount currencyID="$currency">')
      ..write('${_amount(totals.taxMinor)}</ram:TaxTotalAmount>')
      ..write('<ram:GrandTotalAmount>${_amount(total)}</ram:GrandTotalAmount>')
      ..write('<ram:TotalPrepaidAmount>${_amount(prepaid)}')
      ..write('</ram:TotalPrepaidAmount>')
      ..write('<ram:DuePayableAmount>${_amount(total - prepaid)}')
      ..write('</ram:DuePayableAmount>')
      ..write('</ram:SpecifiedTradeSettlementHeaderMonetarySummation>')
      ..write('</ram:ApplicableHeaderTradeSettlement>')
      ..write('</rsm:SupplyChainTradeTransaction>')
      ..write('</rsm:CrossIndustryInvoice>\n');
    return _ascii(out.toString());
  }

  /// Writes letters like `ö` or `€` as character references. The XML means
  /// the same, and stays plain ASCII: the PDF library sizes the attachment
  /// by characters, which is only right for ASCII.
  static String _ascii(String xml) {
    final out = StringBuffer();
    for (final rune in xml.runes) {
      out.write(
        rune < 0x80
            ? String.fromCharCode(rune)
            : '&#x${rune.toRadixString(16).toUpperCase()};',
      );
    }
    return out.toString();
  }

  /// UN/ECE Recommendation 20 code for a unit typed on a line.
  static String unitCode(String unit) {
    final u = unit.trim().toLowerCase();
    if (LineItem.isTimeUnit(unit)) return 'HUR';
    return switch (u) {
      'm' || 'mtr' || 'meter' || 'metre' || 'mètre' || 'metro' => 'MTR',
      'm²' || 'm2' || 'qm' || 'sqm' => 'MTK',
      'm³' || 'm3' || 'cbm' => 'MTQ',
      'km' => 'KMT',
      'kg' => 'KGM',
      'l' || 'ltr' || 'litre' || 'liter' || 'litro' => 'LTR',
      'day' ||
      'days' ||
      'tag' ||
      'tage' ||
      'jour' ||
      'jours' ||
      'día' ||
      'días' ||
      'dag' ||
      'dagen' => 'DAY',
      'min' || 'mins' || 'minute' || 'minutes' => 'MIN',
      'pauschal' || 'forfait' || 'lump sum' || 'ls' => 'LS',
      _ => 'C62',
    };
  }

  /// The country a VAT number belongs to, from its two-letter start
  /// (Greece writes `EL`). Null when it doesn't start with letters.
  static String? countryOfVatNumber(String vatNumber) {
    final match = RegExp('^([A-Za-z]{2})').firstMatch(vatNumber.trim());
    if (match == null) return null;
    final code = match.group(1)!.toUpperCase();
    return code == 'EL' ? 'GR' : code;
  }

  static String _lineTax(String category, int rate) =>
      '<ram:ApplicableTradeTax>'
      '<ram:TypeCode>VAT</ram:TypeCode>'
      '<ram:CategoryCode>$category</ram:CategoryCode>'
      '<ram:RateApplicablePercent>${_rate(rate)}</ram:RateApplicablePercent>'
      '</ram:ApplicableTradeTax>';

  static String _taxRegistration(String scheme, String id) =>
      '<ram:SpecifiedTaxRegistration><ram:ID schemeID="$scheme">'
      '${escapeXml(id)}</ram:ID></ram:SpecifiedTaxRegistration>';

  static String _indicator({required bool charge}) =>
      '<ram:ChargeIndicator><udt:Indicator>$charge</udt:Indicator>'
      '</ram:ChargeIndicator>';

  /// Free-text address → postcode, city and up to three lines. The last
  /// line that starts with a postcode gives postcode and city.
  static String _address(String address, String country) {
    final rows = address.split(RegExp(r'[\r\n]+'));
    // "Main St 1, 10115 Berlin" typed on one line.
    final parts = rows.where((r) => r.trim().isNotEmpty).length == 1
        ? address.split(',')
        : rows;
    final lines = parts
        .map((l) => l.trim().replaceAll(RegExp(r',$'), ''))
        .where((l) => l.isNotEmpty)
        .toList();
    String? postcode;
    String? city;
    final postal = RegExp(
      r'^((?:[A-Z]{1,2}-)?\d{4}(?:-\d{3}|\d|\s?[A-Z]{2})?)\s+(.+)$',
    );
    for (var i = lines.length - 1; i >= 0; i--) {
      final m = postal.firstMatch(lines[i]);
      if (m != null) {
        postcode = m.group(1);
        city = m.group(2);
        lines.removeAt(i);
        break;
      }
    }
    if (city == null && lines.length > 1) city = lines.removeLast();
    final street = [
      ...lines.take(2),
      if (lines.length > 2) lines.skip(2).join(', '),
    ];
    final out = StringBuffer('<ram:PostalTradeAddress>');
    if (postcode != null) {
      out.write('<ram:PostcodeCode>${escapeXml(postcode)}</ram:PostcodeCode>');
    }
    for (final (i, name) in const ['LineOne', 'LineTwo', 'LineThree'].indexed) {
      if (i < street.length) {
        out.write('<ram:$name>${escapeXml(street[i])}</ram:$name>');
      }
    }
    if (city != null) {
      out.write('<ram:CityName>${escapeXml(city)}</ram:CityName>');
    }
    out
      ..write('<ram:CountryID>$country</ram:CountryID>')
      ..write('</ram:PostalTradeAddress>');
    return out.toString();
  }

  /// The calendar date as printed on the PDF.
  /// The seller's contact (BG-6): their name with phone and email, when
  /// either is known. German XRechnung readers ask for it.
  static String _sellerContact(BusinessProfile profile) {
    final phone = profile.phone.trim();
    final email = profile.email.trim();
    if (phone.isEmpty && email.isEmpty) return '';
    final out = StringBuffer('<ram:DefinedTradeContact>')
      ..write('<ram:PersonName>${escapeXml(profile.name.trim())}')
      ..write('</ram:PersonName>');
    if (phone.isNotEmpty) {
      out.write(
        '<ram:TelephoneUniversalCommunication><ram:CompleteNumber>'
        '${escapeXml(phone)}'
        '</ram:CompleteNumber></ram:TelephoneUniversalCommunication>',
      );
    }
    if (email.isNotEmpty) {
      out.write(
        '<ram:EmailURIUniversalCommunication><ram:URIID>'
        '${escapeXml(email)}'
        '</ram:URIID></ram:EmailURIUniversalCommunication>',
      );
    }
    out.write('</ram:DefinedTradeContact>');
    return out.toString();
  }

  static String _date(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '<udt:DateTimeString format="102">$y$m$day</udt:DateTimeString>';
  }

  /// Minor units → `1234.56`.
  static String _amount(int minor) {
    final sign = minor < 0 ? '-' : '';
    final abs = minor.abs();
    return '$sign${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')}';
  }

  /// Thousandths → `2.500`.
  static String _quantity(int milli) {
    final sign = milli < 0 ? '-' : '';
    final abs = milli.abs();
    return '$sign${abs ~/ 1000}.${(abs % 1000).toString().padLeft(3, '0')}';
  }

  /// Basis points → `19.00`.
  static String _rate(int basisPoints) => _amount(basisPoints);

  static String _orDefault(String value, String fallback) =>
      value.trim().isEmpty ? fallback : value.trim();

  /// Makes [s] safe as XML text or attribute value.
  static String escapeXml(String s) => s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');
}
