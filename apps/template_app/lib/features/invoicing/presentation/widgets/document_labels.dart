import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/trade.dart';

/// Translated names and colours for documents, shared by every screen.
extension DocumentLabelsX on BuildContext {
  String kindName(DocumentKind kind) => switch (kind) {
    DocumentKind.estimate => l10n.docEstimate,
    DocumentKind.invoice => l10n.docInvoice,
    DocumentKind.creditNote => l10n.docCreditNote,
  };

  String statusName(Document doc, DateTime today) {
    if (doc.isOverdue(today)) return l10n.statusOverdue;
    if (doc.isPartlyPaid) return l10n.statusPartlyPaid;
    if (doc.isCredited) return l10n.statusCredited;
    if (doc.isCreditNote && doc.status == DocumentStatus.sent) {
      return l10n.statusIssued;
    }
    return switch (doc.status) {
      DocumentStatus.draft => l10n.statusDraft,
      DocumentStatus.sent => l10n.statusSent(doc.kind.name),
      DocumentStatus.accepted => l10n.statusAccepted,
      DocumentStatus.paid => l10n.statusPaid,
      DocumentStatus.voided => l10n.statusVoid(doc.kind.name),
    };
  }

  /// Background and text colour of a status chip. Each pair differs in
  /// lightness too, not only hue, so it reads for colour-blind users.
  (Color, Color) statusColors(Document doc, DateTime today) {
    final c = colors;
    if (doc.isOverdue(today)) return (c.errorContainer, c.onErrorContainer);
    return switch (doc.status) {
      DocumentStatus.paid ||
      DocumentStatus.accepted => (c.tertiaryContainer, c.onTertiaryContainer),
      DocumentStatus.sent => (c.primaryContainer, c.onPrimaryContainer),
      DocumentStatus.draft ||
      DocumentStatus.voided => (c.surfaceContainerHighest, c.onSurfaceVariant),
    };
  }

  String tradeName(Trade trade) => switch (trade) {
    Trade.plumber => l10n.tradePlumber,
    Trade.electrician => l10n.tradeElectrician,
    Trade.painter => l10n.tradePainter,
    Trade.cleaner => l10n.tradeCleaner,
    Trade.handyman => l10n.tradeHandyman,
    Trade.other => l10n.tradeOther,
  };
}
