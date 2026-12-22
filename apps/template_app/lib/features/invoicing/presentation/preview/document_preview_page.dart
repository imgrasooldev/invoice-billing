import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/payment.dart';
import '../../invoicing_routes.dart';
import '../format/amounts.dart';
import '../pdf/document_pdf.dart';
import '../pdf/factur_x.dart';
import '../pdf/receipt_pdf.dart';
import '../share/document_share.dart';
import '../widgets/document_labels.dart';
import '../widgets/tax_label.dart';
import 'document_preview_cubit.dart';
import 'payment_sheet.dart';
import 'repeat_sheet.dart';
import 'sign_estimate_page.dart';

/// The finished PDF, with send and next-step actions.
class DocumentPreviewPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<DocumentPreviewCubit, DocumentPreviewState>(
      listenWhen: (a, b) =>
          (b.failure != null && a.failure != b.failure) ||
          (b.openedDraftId != null && a.openedDraftId != b.openedDraftId),
      listener: (context, state) {
        if (state.openedDraftId != null) {
          context.pushReplacement(InvoicingRoutes.edit(state.openedDraftId!));
        } else if (state.failure != null) {
          context.showMessage(state.failure!.localized(l10n), isError: true);
        }
      },
      builder: (context, state) {
        final doc = state.document;
        final profile = state.profile;
        if (state.status == PreviewStatus.loading) {
          return const Scaffold(body: LoadingView());
        }
        if (doc == null || profile == null) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(title: l10n.errorNotFound),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(doc.number),
            actions: [
              if (doc.status == DocumentStatus.draft)
                IconButton(
                  tooltip: l10n.actionEdit,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () =>
                      context.pushReplacement(InvoicingRoutes.edit(doc.id)),
                ),
              _MoreMenu(document: doc),
            ],
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.sm,
                  Space.md,
                  Space.xl,
                ),
                children: [
                  _Hero(document: doc),
                  Space.gapLg,
                  if (doc.isInvoice &&
                      doc.paidMinor > 0 &&
                      doc.status != DocumentStatus.voided) ...[
                    PaymentProgress(
                      invoice: doc,
                      onRemove: (id) => unawaited(
                        context.read<DocumentPreviewCubit>().removePayment(id),
                      ),
                      onReceipt: (payment) => unawaited(
                        shareReceipt(context, doc, payment, profile),
                      ),
                    ),
                    Space.gapMd,
                  ],
                  if (doc.repeats) ...[_RepeatNote(document: doc), Space.gapMd],
                  _PdfCard(document: doc, profile: profile),
                  Space.gapMd,
                  _Activity(document: doc),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.md,
                Space.sm,
                Space.md,
                Space.md,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [_Actions(document: doc, profile: profile)],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The PDF of [doc], with labels in the app's language.
Future<Uint8List> buildDocumentPdf(
  BuildContext context,
  Document doc,
  BusinessProfile profile,
  PdfPageFormat format,
) async {
  final l10n = context.l10n;
  final kind = doc.kind;
  final title = context.kindName(kind);
  final regular = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
  final bold = await rootBundle.load('assets/fonts/Roboto-Bold.ttf');
  // Invoices and credit notes carry their e-invoice (Factur-X/ZUGFeRD),
  // so the client's accounting software can read them without retyping.
  final eInvoice = FacturX.appliesTo(doc);
  final colorProfile = eInvoice
      ? (await rootBundle.load('assets/pdf/sRGB2014.icc')).buffer.asUint8List()
      : null;
  return await DocumentPdf.build(
    document: doc,
    profile: profile,
    format: format,
    regularFont: regular,
    boldFont: bold,
    eInvoiceXml: eInvoice
        ? FacturX.build(document: doc, profile: profile)
        : null,
    colorProfile: colorProfile,
    labels: PdfLabels(
      title: title,
      number: l10n.pdfNumber,
      issued: l10n.pdfIssued,
      // A credit note is dated, not due.
      due: switch (kind) {
        DocumentKind.invoice => l10n.pdfDue,
        DocumentKind.estimate => l10n.pdfValidUntil,
        DocumentKind.creditNote => '',
      },
      billTo: kind == DocumentKind.estimate
          ? l10n.pdfPreparedFor
          : l10n.pdfBillTo,
      reference: kind == DocumentKind.creditNote
          ? l10n.pdfCreditFor
          : l10n.pdfReference,
      credited: l10n.pdfCredited,
      description: l10n.pdfDescription,
      quantity: l10n.pdfQuantity,
      unitPrice: l10n.pdfUnitPrice,
      amount: l10n.pdfAmount,
      subtotal: l10n.totalsSubtotal,
      discount: l10n.pdfDiscount,
      vat: taxLabel(l10n, profile.countryCode),
      total: l10n.totalsTotal,
      deposit: l10n.pdfDeposit,
      withholding: withholdingLabel(l10n, profile.countryCode),
      included: l10n.pdfIncluded,
      vatNumber: l10n.pdfVatNumber,
      reverseCharge: l10n.pdfReverseCharge,
      paymentDetails: l10n.pdfPaymentDetails,
      footer: l10n.pdfFooter,
      signature: l10n.pdfSigned,
      amountPaid: l10n.pdfAmountPaid,
      balanceDue: l10n.pdfBalanceDue,
      labourIncluded: profile.countryCode == 'DE'
          ? l10n.pdfLabourIncluded35a
          : l10n.pdfLabourIncluded,
      scanToPay: l10n.pdfScanToPay,
      acceptedBy: l10n.pdfAcceptedBy,
      stamp: switch (doc.status) {
        DocumentStatus.paid when doc.isCredited => l10n.statusCredited,
        DocumentStatus.paid => l10n.statusPaid,
        DocumentStatus.voided => l10n.statusVoid(doc.kind.name),
        DocumentStatus.accepted => l10n.statusAccepted,
        _ => null,
      },
    ),
  );
}

/// The client signs the estimate on this phone; it becomes accepted.
Future<void> signHere(BuildContext context, Document estimate) async {
  final cubit = context.read<DocumentPreviewCubit>();
  final signed = await showSignEstimatePage(context, estimate);
  if (signed == null) return;
  await cubit.acceptWithSignature(signed.png, signed.name);
}

class _Actions extends StatelessWidget {
  const new({required this.document, required this.profile});

  final Document document;
  final BusinessProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DocumentPreviewCubit>();
    final busy = context.select<DocumentPreviewCubit, bool>(
      (c) => c.state.isWorking,
    );
    final canSend = document.status != DocumentStatus.voided;

    Future<void> share() async {
      final shared = await shareDocument(context, document, profile);
      if (shared) await cubit.markSentIfDraft();
    }

    final next = switch (document) {
      Document(isInvoice: true, status: DocumentStatus.sent) => AppButton(
        label: l10n.paymentRecordTitle,
        icon: Icons.payments_outlined,
        expand: true,
        isLoading: busy,
        onPressed: () async {
          final entry = await showRecordPaymentSheet(context, document);
          if (entry == null) return;
          await cubit.recordPayment(
            amountMinor: entry.amountMinor,
            receivedOn: entry.receivedOn,
            method: entry.method,
            note: entry.note,
          );
        },
      ),
      Document(isEstimate: true, status: DocumentStatus.sent) => AppButton(
        label: l10n.signAction,
        icon: Icons.draw_outlined,
        expand: true,
        isLoading: busy,
        onPressed: () => unawaited(signHere(context, document)),
      ),
      Document(isEstimate: true, status: DocumentStatus.accepted) => AppButton(
        label: l10n.previewToInvoice,
        icon: Icons.receipt_long_outlined,
        expand: true,
        isLoading: busy,
        onPressed: cubit.convertToInvoice,
      ),
      _ => null,
    };

    return Row(
      children: [
        if (canSend)
          Expanded(
            child: next == null
                ? AppButton(
                    label: l10n.previewSend(document.kind.name),
                    icon: Icons.send_outlined,
                    expand: true,
                    onPressed: () => unawaited(share()),
                  )
                : AppButton.secondary(
                    label: l10n.previewShareAgain,
                    icon: Icons.ios_share,
                    expand: true,
                    onPressed: () => unawaited(share()),
                  ),
          ),
        if (next != null) ...[Space.gapSm, Expanded(child: next)],
      ],
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const new({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DocumentPreviewCubit>();
    final canVoid =
        !document.isCreditNote &&
        document.status != DocumentStatus.voided &&
        document.status != DocumentStatus.draft;
    final canAccept =
        document.isEstimate && document.status == DocumentStatus.sent;
    final canSign =
        document.isEstimate && document.status == DocumentStatus.draft;
    final canCredit =
        document.isInvoice &&
        (document.status == DocumentStatus.sent ||
            document.status == DocumentStatus.paid);
    final canRemind = document.isOutstanding;
    final canRepeat =
        document.isInvoice &&
        (document.status == DocumentStatus.sent ||
            document.status == DocumentStatus.paid);
    final profile = context.select<DocumentPreviewCubit, BusinessProfile?>(
      (c) => c.state.profile,
    );

    return MenuAnchor(
      builder: (context, controller, _) => IconButton(
        tooltip: l10n.actionMore,
        icon: const Icon(Icons.more_vert),
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
      menuChildren: [
        if (canRemind && profile != null)
          MenuItemButton(
            leadingIcon: const Icon(Icons.notifications_active_outlined),
            onPressed: () => unawaited(
              shareDocument(context, document, profile, reminder: true),
            ),
            child: Text(l10n.previewRemind),
          ),
        if (canRepeat)
          MenuItemButton(
            leadingIcon: const Icon(Icons.event_repeat),
            onPressed: () async {
              final months = await showRepeatSheet(context, document);
              if (months != null) await cubit.setRepeat(months);
            },
            child: Text(l10n.repeatMenu),
          ),
        if (!document.isCreditNote)
          MenuItemButton(
            leadingIcon: const Icon(Icons.copy_outlined),
            onPressed: cubit.duplicate,
            child: Text(l10n.previewDuplicate),
          ),
        if (canCredit)
          MenuItemButton(
            leadingIcon: const Icon(Icons.undo),
            onPressed: cubit.createCreditNote,
            child: Text(l10n.creditNoteCreate),
          ),
        if (canSign)
          MenuItemButton(
            leadingIcon: const Icon(Icons.draw_outlined),
            onPressed: () => unawaited(signHere(context, document)),
            child: Text(l10n.signAction),
          ),
        if (canAccept)
          MenuItemButton(
            leadingIcon: const Icon(Icons.receipt_long_outlined),
            onPressed: cubit.convertToInvoice,
            child: Text(l10n.previewToInvoice),
          ),
        if (canAccept)
          MenuItemButton(
            leadingIcon: const Icon(Icons.thumb_up_alt_outlined),
            onPressed: cubit.markAccepted,
            child: Text(l10n.previewMarkAccepted),
          ),
        if (canVoid)
          MenuItemButton(
            leadingIcon: const Icon(Icons.block),
            onPressed: () async {
              final confirmed = await confirm(
                context,
                title: l10n.previewVoidTitle(document.number),
                message: l10n.previewVoidMessage,
                confirmLabel: l10n.previewVoid,
                cancelLabel: l10n.actionCancel,
                isDestructive: true,
              );
              if (confirmed) await cubit.voidDocument();
            },
            child: Text(l10n.previewVoid),
          ),
      ],
    );
  }
}

/// Shares the A4 PDF with a ready-written e-mail subject and message.
/// [reminder]: the polite "payment is due" wording instead.
Future<bool> shareDocument(
  BuildContext context,
  Document document,
  BusinessProfile profile, {
  bool reminder = false,
}) async {
  final l10n = context.l10n;
  final kind = context.kindName(document.kind);
  // A reminder asks for what is still owed, not the original total.
  final amount = Amounts.money(
    reminder ? document.balanceMinor : document.totals.totalMinor,
    document.currencyCode,
  );
  final due = DateFormat.yMMMd().format(document.dueDate);
  final bytes = await buildDocumentPdf(
    context,
    document,
    profile,
    pageFormatOf(profile.paperSize),
  );
  return await DocumentShare.pdf(
    bytes: bytes,
    fileName: '${document.number}.pdf',
    subject: reminder
        ? l10n.shareReminderSubject(document.number)
        : l10n.shareSubject(kind, document.number, profile.name),
    message: reminder
        ? l10n.shareReminderMessage(
            document.clientName,
            document.number,
            amount,
            due,
            profile.name,
          )
        : l10n.shareMessage(
            document.clientName,
            kind.toLowerCase(),
            document.number,
            amount,
            profile.name,
          ),
  );
}

class _RepeatNote extends StatelessWidget {
  const new({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(
        Icons.event_repeat,
        size: 18,
        color: context.colors.onSurfaceVariant,
      ),
      Space.gapSm,
      Expanded(
        child: Text(
          context.l10n.repeatNext(
            repeatName(context, document.repeatMonths),
            DateFormat.yMMMd().format(document.nextRepeatOn!),
          ),
          style: context.text.bodySmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ),
    ],
  );
}

/// A receipt for one payment, shared as a PDF.
Future<void> shareReceipt(
  BuildContext context,
  Document invoice,
  Payment payment,
  BusinessProfile profile,
) async {
  final l10n = context.l10n;
  final regular = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
  final bold = await rootBundle.load('assets/fonts/Roboto-Bold.ttf');
  if (!context.mounted) return;
  final number = ReceiptPdf.numberOf(invoice, payment);
  final amount = Amounts.money(payment.amountMinor, invoice.currencyCode);
  final bytes = await ReceiptPdf.build(
    invoice: invoice,
    payment: payment,
    profile: profile,
    format: pageFormatOf(profile.paperSize),
    regularFont: regular,
    boldFont: bold,
    labels: ReceiptLabels(
      title: l10n.receiptTitle,
      number: l10n.pdfNumber,
      date: l10n.paymentDate,
      receivedFrom: l10n.receiptFrom,
      amount: l10n.paymentAmount,
      method: l10n.receiptMethod,
      methodName: context.paymentMethodName(payment.method),
      reference: l10n.paymentNote,
      forInvoice: l10n.receiptForInvoice,
      invoiceTotal: l10n.totalsTotal,
      paidToDate: l10n.receiptPaidToDate,
      balance: l10n.pdfBalanceDue,
      thanks: l10n.receiptThanks,
      vatNumber: l10n.pdfVatNumber,
      footer: l10n.pdfFooter,
    ),
  );
  await DocumentShare.pdf(
    bytes: bytes,
    fileName: '$number.pdf',
    subject: l10n.receiptSubject(number, profile.name),
    message: l10n.receiptMessage(
      invoice.clientName,
      amount,
      invoice.number,
      profile.name,
    ),
  );
}

PdfPageFormat pageFormatOf(PaperSize size) => switch (size) {
  PaperSize.a4 => PdfPageFormat.a4,
  PaperSize.letter => PdfPageFormat.letter,
  PaperSize.a5 => PdfPageFormat.a5,
};

/// Status, who owes what, and the big number.
class _Hero extends StatelessWidget {
  const new({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = document;
    final today = DateUtils.dateOnly(DateTime.now());
    final (chipBg, chipInk) = context.statusColors(doc, today);
    final owes = doc.isOutstanding;
    String money(int minor) => Amounts.money(minor, doc.currencyCode);
    final dates = DateFormat.MMMd();

    final status = [
      context.statusName(doc, today),
      if (owes) l10n.detailDueOn(dates.format(doc.dueDate)),
    ].join(' · ');

    return Column(
      children: [
        Space.gapSm,
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md - Space.xs,
            vertical: Space.xs,
          ),
          decoration: BoxDecoration(
            color: chipBg,
            borderRadius: Corners.pillBorder,
          ),
          child: Text(
            status,
            style: context.text.labelMedium?.copyWith(
              color: chipInk,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Space.gapMd,
        Text(
          owes ? l10n.detailStillOwes(doc.clientName) : doc.clientName,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            money(owes ? doc.balanceMinor : doc.totals.totalMinor),
            style: context.text.displayMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -1.5,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        if (owes && doc.paidMinor > 0)
          Text(
            l10n.detailOfTotal(
              money(doc.totals.totalMinor),
              money(doc.paidMinor),
            ),
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

/// The PDF as a card; opens full screen.
class _PdfCard extends StatelessWidget {
  const new({required this.document, required this.profile});

  final Document document;
  final BusinessProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = switch (profile.layout) {
      DocumentLayout.classic => l10n.styleClassic,
      DocumentLayout.bold => l10n.styleBold,
      DocumentLayout.minimal => l10n.styleMinimal,
    };
    final paper = switch (profile.paperSize) {
      PaperSize.a4 => 'A4',
      PaperSize.letter => l10n.paperLetter,
      PaperSize.a5 => 'A5',
    };
    final accent = profile.layout == DocumentLayout.minimal
        ? context.colors.onSurface
        : Color(profile.accentArgb);

    void open() => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (pageContext) => Scaffold(
          appBar: AppBar(title: Text(document.number)),
          body: PdfPreview(
            build: (format) =>
                buildDocumentPdf(pageContext, document, profile, format),
            initialPageFormat: pageFormatOf(profile.paperSize),
            canChangeOrientation: false,
            canChangePageFormat: false,
            canDebug: false,
            allowPrinting: false,
            allowSharing: false,
            pdfFileName: '${document.number}.pdf',
            loadingWidget: const LoadingView(),
          ),
        ),
      ),
    );

    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: Corners.lgBorder,
        side: BorderSide(color: context.colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.all(Space.md - Space.xs),
          child: Row(
            children: [
              // A small drawing of a page in the document's own colour.
              ExcludeSemantics(
                child: Container(
                  width: 56,
                  height: 74,
                  padding: const EdgeInsets.all(Space.xs + 2),
                  decoration: BoxDecoration(
                    color: context.colors.surfaceContainerLow,
                    borderRadius: Corners.smBorder,
                    border: Border.all(color: context.colors.outlineVariant),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(width: 28, height: 5, color: accent),
                      const SizedBox(height: 5),
                      for (final w in const [40.0, 40.0, 28.0]) ...[
                        Container(
                          width: w,
                          height: 3,
                          color: context.colors.outlineVariant,
                        ),
                        const SizedBox(height: 3),
                      ],
                      const Spacer(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          width: 18,
                          height: 4,
                          color: context.colors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Space.gapMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${document.number}.pdf',
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '$style · $paper',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(onPressed: open, child: Text(l10n.detailOpenPdf)),
            ],
          ),
        ),
      ),
    );
  }
}

/// What happened to the document, oldest first, then what comes next.
class _Activity extends StatelessWidget {
  const new({required this.document});

  final Document document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final doc = document;
    final c = context.colors;
    final dates = DateFormat.yMMMd();
    String money(int minor) => Amounts.money(minor, doc.currencyCode);
    final today = DateUtils.dateOnly(DateTime.now());

    // (title, date line, icon, dot colour, still to come)
    final steps = <(String, String, IconData, Color, bool)>[
      (
        doc.isInvoice && doc.sourceEstimateId != null
            ? l10n.activityFromEstimate
            : l10n.activityCreated,
        dates.format(doc.createdAt.toLocal()),
        Icons.edit_note,
        c.outline,
        false,
      ),
      if (doc.status != DocumentStatus.draft)
        (
          doc.isCreditNote ? l10n.statusIssued : l10n.activitySent,
          '',
          Icons.send_outlined,
          c.primary,
          false,
        ),
      for (final p in doc.receipts)
        if (p.method == PaymentMethod.creditNote)
          (
            l10n.activityCredited(money(p.amountMinor), p.note),
            dates.format(p.receivedOn),
            Icons.undo,
            c.secondary,
            false,
          )
        else
          (
            l10n.activityReceived(
              money(p.amountMinor),
              context.paymentMethodName(p.method),
            ),
            dates.format(p.receivedOn),
            Icons.check,
            c.tertiary,
            false,
          ),
      if (doc.status == DocumentStatus.accepted)
        (
          doc.isSigned
              ? l10n.activitySigned(doc.acceptedBy)
              : l10n.statusAccepted,
          dates.format((doc.acceptedAt ?? doc.updatedAt).toLocal()),
          Icons.thumb_up_alt_outlined,
          c.tertiary,
          false,
        ),
      if (doc.status == DocumentStatus.voided)
        (
          l10n.statusVoid(doc.kind.name),
          dates.format(doc.updatedAt.toLocal()),
          Icons.block,
          c.error,
          false,
        ),
      if (doc.isOutstanding)
        (
          doc.isOverdue(today) ? l10n.statusOverdue : l10n.activityDue,
          dates.format(doc.dueDate),
          Icons.schedule,
          doc.isOverdue(today) ? c.error : c.outlineVariant,
          true,
        ),
    ];

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: Corners.lgBorder,
        side: BorderSide(color: c.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.md,
          Space.md,
          Space.md,
          Space.xs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.activityTitle,
              style: context.text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            Space.gapMd,
            for (final (title, date, icon, dot, future) in steps)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.md - Space.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: dot,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 14, color: c.surface),
                    ),
                    Space.gapMd,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: context.text.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: future ? c.onSurfaceVariant : null,
                            ),
                          ),
                          if (date.isNotEmpty)
                            Text(
                              date,
                              style: context.text.bodySmall?.copyWith(
                                color: c.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
