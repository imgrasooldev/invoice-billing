import 'dart:async';

import 'package:flutter/services.dart' show rootBundle;
import 'package:go_router/go_router.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/client_statement.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../format/amounts.dart';
import '../home/documents_page.dart';
import '../pdf/statement_pdf.dart';
import '../share/document_share.dart';
import 'client_sheets.dart';

/// One client: what they owe, their estimates and invoices, and the
/// actions a business takes for them (bill again, send a statement).
class ClientDetailPage extends StatelessWidget {
  const new({
    required this.clientId,
    required this.clients,
    required this.documents,
    required this.profiles,
    super.key,
  });

  final String clientId;
  final ClientRepository clients;
  final DocumentRepository documents;
  final BusinessProfileRepository profiles;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StreamBuilder<List<Client>>(
      stream: clients.watchClients(),
      builder: (context, clientSnap) {
        final client = clientSnap.data
            ?.where((c) => c.id == clientId)
            .firstOrNull;
        if (clientSnap.hasData && client == null) {
          return Scaffold(
            appBar: AppBar(),
            body: ErrorView(title: l10n.errorNotFound),
          );
        }
        if (client == null) return const Scaffold(body: LoadingView());
        return StreamBuilder<BusinessProfile?>(
          stream: profiles.watchProfile(),
          builder: (context, profileSnap) => StreamBuilder<List<Document>>(
            stream: documents.watchDocuments(),
            builder: (context, docSnap) {
              final profile = profileSnap.data;
              final all = docSnap.data;
              if (profile == null || all == null) {
                return const Scaffold(body: LoadingView());
              }
              return _Body(
                client: client,
                profile: profile,
                documents: [
                  for (final d in all)
                    if (d.clientId == client.id) d,
                ],
                clients: clients,
              );
            },
          ),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const new({
    required this.client,
    required this.profile,
    required this.documents,
    required this.clients,
  });

  final Client client;
  final BusinessProfile profile;
  final List<Document> documents;
  final ClientRepository clients;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final statement = ClientStatement.of(
      client: client,
      documents: documents,
      today: today,
      currencyCode: profile.currencyCode,
    );
    final contact = [
      client.email,
      client.phone,
    ].where((s) => s.isNotEmpty).join(' · ');

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: l10n.actionEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () =>
                unawaited(showClientForm(context, clients, client: client)),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              0,
              Space.lg,
              Space.xxl,
            ),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: context.colors.primaryContainer,
                    foregroundColor: context.colors.onPrimaryContainer,
                    child: Text(
                      client.initials,
                      semanticsLabel: '',
                      style: context.text.titleMedium,
                    ),
                  ),
                  Space.gapMd,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(client.name, style: context.text.headlineSmall),
                        if (contact.isNotEmpty)
                          Text(
                            contact,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Space.gapLg,
              _Balance(statement: statement),
              Space.gapMd,
              Row(
                children: [
                  Expanded(
                    child: AppButton.secondary(
                      label: l10n.clientStatement,
                      icon: Icons.summarize_outlined,
                      expand: true,
                      onPressed: statement.isEmpty
                          ? null
                          : () =>
                                unawaited(_shareStatement(context, statement)),
                    ),
                  ),
                  Space.gapSm,
                  Expanded(
                    child: AppButton(
                      label: l10n.clientNewInvoice,
                      icon: Icons.add,
                      expand: true,
                      onPressed: () => context.push(
                        InvoicingRoutes.create(
                          DocumentKind.invoice,
                          clientId: client.id,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Space.gapXl,
              Text(
                l10n.clientDocuments,
                style: context.text.labelLarge?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              Space.gapSm,
              if (documents.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: Space.lg),
                  child: Text(
                    l10n.clientNoDocuments,
                    textAlign: TextAlign.center,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                )
              else
                for (final d in documents) ...[
                  DocumentTile(document: d, today: today),
                  Space.gapSm,
                ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _shareStatement(
    BuildContext context,
    ClientStatement statement,
  ) async {
    final l10n = context.l10n;
    final regular = await rootBundle.load('assets/fonts/Roboto-Regular.ttf');
    final bold = await rootBundle.load('assets/fonts/Roboto-Bold.ttf');
    final bytes = await StatementPdf.build(
      statement: statement,
      profile: profile,
      regularFont: regular,
      boldFont: bold,
      labels: StatementLabels(
        title: l10n.statementTitle,
        date: l10n.statementDate,
        to: l10n.statementTo,
        invoice: l10n.statementInvoice,
        issued: l10n.pdfIssued,
        due: l10n.pdfDue,
        total: l10n.totalsTotal,
        paid: l10n.pdfAmountPaid,
        balance: l10n.pdfBalanceDue,
        overdue: l10n.statusOverdue,
        totalOwed: l10n.statementTotalOwed,
        ofWhichOverdue: l10n.statementOverdue('{amount}'),
        nothingOwed: l10n.statementNothingOwed,
        paymentDetails: l10n.pdfPaymentDetails,
        footer: l10n.pdfFooter,
      ),
    );
    final amount = Amounts.money(statement.owedMinor, statement.currencyCode);
    await DocumentShare.pdf(
      bytes: bytes,
      fileName: '${l10n.statementTitle}-${client.name}.pdf'.replaceAll(
        RegExp(r'[^\w\-.]+'),
        '-',
      ),
      subject: l10n.statementSubject(profile.name),
      message: l10n.statementMessage(client.name, amount, profile.name),
    );
  }
}

/// What the client owes, in the same ink card as the home screen.
class _Balance extends StatelessWidget {
  const new({required this.statement});

  final ClientStatement statement;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ink = context.colors.onInverseSurface;
    String money(int minor) => Amounts.money(minor, statement.currencyCode);
    return Card(
      color: context.colors.inverseSurface,
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.clientOwes,
              style: context.text.bodyMedium?.copyWith(
                color: ink.withValues(alpha: 0.8),
              ),
            ),
            Space.gapXs,
            Text(
              money(statement.owedMinor),
              style: context.text.headlineMedium?.copyWith(color: ink),
            ),
            Space.gapSm,
            Text(
              [
                l10n.clientInvoicedTotal(money(statement.invoicedMinor)),
                if (statement.overdueMinor > 0)
                  l10n.statementOverdue(money(statement.overdueMinor)),
              ].join(' · '),
              style: context.text.bodySmall?.copyWith(
                color: ink.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
