import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../preview/document_preview_page.dart';
import 'document_editor_cubit.dart';

/// The draft as the client will see it, before it is saved.
class DraftPreview extends StatelessWidget {
  const new({required this.state, super.key});

  final DocumentEditorState state;

  @override
  Widget build(BuildContext context) {
    final profile = state.profile;
    if (profile == null) {
      return ErrorView(title: context.l10n.errorNotFound);
    }
    final draft = state.draft;
    final client = state.client;
    final now = DateTime.now().toUtc();
    final document = Document(
      id: draft.id ?? 'draft',
      kind: draft.kind,
      number: state.number ?? '—',
      status: DocumentStatus.draft,
      issueDate: draft.issueDate,
      dueDate: draft.dueDate,
      currencyCode: state.currencyCode,
      lines: draft.lines,
      clientId: client?.id,
      clientName: client?.name ?? '',
      clientAddress: client?.address ?? '',
      clientVatNumber: client?.vatNumber ?? '',
      notes: draft.notes,
      depositPercent: draft.depositPercent,
      discountBasisPoints: draft.discountBasisPoints,
      withholdingBasisPoints: draft.withholdingBasisPoints,
      pricesIncludeTax: draft.pricesIncludeTax,
      reference: draft.reference,
      createdAt: now,
      updatedAt: now,
    );
    return PdfPreview(
      key: ValueKey(draft),
      build: (format) => buildDocumentPdf(context, document, profile, format),
      initialPageFormat: pageFormatOf(profile.paperSize),
      canChangeOrientation: false,
      canChangePageFormat: false,
      canDebug: false,
      allowPrinting: false,
      allowSharing: false,
      loadingWidget: const LoadingView(),
    );
  }
}
