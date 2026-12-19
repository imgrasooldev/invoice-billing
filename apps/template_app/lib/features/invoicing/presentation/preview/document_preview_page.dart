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
import '../pdf/receipt_pdf.dart';
import '../share/document_share.dart';
import '../widgets/document_labels.dart';
import 'document_preview_cubit.dart';
import 'payment_sheet.dart';
import 'repeat_sheet.dart';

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
          body: PdfPreview(
            // Rebuilds the PDF whenever the status changes (PAID stamp…).
            key: ValueKey((doc.status, doc.paidMinor)),
            build: (format) => _buildPdf(context, doc, profile, format),
            initialPageFormat: pageFormatOf(profile.paperSize),
            canChangeOrientation: false,
            canChangePageFormat: false,
            canDebug: false,
            allowPrinting: false,
            allowSharing: false,
            pdfFileName: '${doc.number}.pdf',
            loadingWidget: const LoadingView(),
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
                children: [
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
                    Space.gapSm,
                  ],
                  if (doc.repeats) ...[_RepeatNote(document: doc), Space.gapSm],
                  _Actions(document: doc, profile: profile),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

Future<Uint8List> _buildPdf(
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
  return await DocumentPdf.build(
    document: doc,
    profile: profile,
    format: format,
    regularFont: regular,
    boldFont: bold,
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
      vat: l10n.pdfVat,
      total: l10n.totalsTotal,
      deposit: l10n.pdfDeposit,
      vatNumber: l10n.pdfVatNumber,
      reverseCharge: l10n.pdfReverseCharge,
      paymentDetails: l10n.pdfPaymentDetails,
      footer: l10n.pdfFooter,
      signature: l10n.pdfSigned,
      amountPaid: l10n.pdfAmountPaid,
      balanceDue: l10n.pdfBalanceDue,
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
      Document(isEstimate: true, status: DocumentStatus.sent) ||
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
  final bytes = await _buildPdf(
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
