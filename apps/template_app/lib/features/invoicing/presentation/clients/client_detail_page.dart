import 'dart:async';

import 'package:flutter/services.dart'
    show Clipboard, ClipboardData, rootBundle;
import 'package:go_router/go_router.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/client_overview.dart';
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

class _Body extends StatefulWidget {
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
  State<_Body> createState() => _BodyState();
}

enum _DocFilter { all, invoices, estimates }

class _BodyState extends State<_Body> {
  _DocFilter _filter = _DocFilter.all;

  Client get client => widget.client;
  BusinessProfile get profile => widget.profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final documents = widget.documents;
    final statement = ClientStatement.of(
      client: client,
      documents: documents,
      today: today,
      currencyCode: profile.currencyCode,
    );
    final overview = ClientOverview.of(
      client: client,
      documents: documents,
      today: today,
      currencyCode: profile.currencyCode,
    );
    final shown = [
      for (final d in documents)
        if (switch (_filter) {
          _DocFilter.all => true,
          _DocFilter.invoices => !d.isEstimate,
          _DocFilter.estimates => d.isEstimate,
        })
          d,
    ];
    final address = client.address.trim();

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: l10n.actionEdit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => unawaited(
              showClientForm(context, widget.clients, client: client),
            ),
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
              Center(child: ClientAvatar(name: client.name, radius: 38)),
              Space.gapMd,
              Text(
                client.name,
                textAlign: TextAlign.center,
                style: context.text.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (address.isNotEmpty)
                Text(
                  address.replaceAll('\n', ', '),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              if (client.phone.isNotEmpty ||
                  client.email.isNotEmpty ||
                  address.isNotEmpty) ...[
                Space.gapLg,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (client.phone.isNotEmpty)
                      _QuickAction(
                        icon: Icons.call_outlined,
                        label: l10n.clientCall,
                        onTap: () =>
                            _open(Uri(scheme: 'tel', path: client.phone)),
                      ),
                    if (client.email.isNotEmpty)
                      _QuickAction(
                        icon: Icons.mail_outline,
                        label: l10n.clientMail,
                        onTap: () =>
                            _open(Uri(scheme: 'mailto', path: client.email)),
                      ),
                    if (address.isNotEmpty)
                      _QuickAction(
                        icon: Icons.map_outlined,
                        label: l10n.clientMap,
                        onTap: () => _open(
                          Uri(
                            scheme: 'geo',
                            path: '0,0',
                            queryParameters: {
                              'q': address.replaceAll('\n', ', '),
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              Space.gapLg,
              _Balance(statement: statement),
              Space.gapSm,
              Row(
                children: [
                  _Figure(
                    value: '${overview.invoiceCount}',
                    label: l10n.filterInvoices,
                  ),
                  Space.gapSm,
                  _Figure(
                    value: '${overview.openEstimateCount}',
                    label: l10n.clientOpenEstimates,
                  ),
                ],
              ),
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
              if (client.email.isNotEmpty ||
                  client.phone.isNotEmpty ||
                  address.isNotEmpty ||
                  client.vatNumber.isNotEmpty) ...[
                Space.gapXl,
                _SectionTitle(l10n.clientDetailsTitle),
                Space.gapSm,
                Material(
                  color: context.colors.surfaceContainerLowest,
                  shape: RoundedRectangleBorder(
                    borderRadius: Corners.lgBorder,
                    side: BorderSide(color: context.colors.outlineVariant),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final (icon, label, value) in [
                        (
                          Icons.mail_outline,
                          l10n.clientEmailLabel,
                          client.email,
                        ),
                        (
                          Icons.call_outlined,
                          l10n.clientPhoneLabel,
                          client.phone,
                        ),
                        (
                          Icons.place_outlined,
                          l10n.clientAddressLabel,
                          address,
                        ),
                        (
                          Icons.badge_outlined,
                          l10n.pdfVatNumber,
                          client.vatNumber,
                        ),
                      ])
                        if (value.isNotEmpty)
                          ListTile(
                            leading: Icon(icon),
                            title: Text(
                              label,
                              style: context.text.bodySmall?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                            subtitle: Text(
                              value,
                              style: context.text.bodyLarge,
                            ),
                            trailing: Icon(
                              Icons.copy_rounded,
                              size: 18,
                              color: context.colors.onSurfaceVariant,
                            ),
                            onTap: () => unawaited(_copy(context, value)),
                          ),
                    ],
                  ),
                ),
              ],
              Space.gapXl,
              _SectionTitle(l10n.clientDocuments),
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
              else ...[
                Wrap(
                  spacing: Space.sm,
                  children: [
                    for (final f in _DocFilter.values)
                      ChoiceChip(
                        label: Text(switch (f) {
                          _DocFilter.all => l10n.filterAll,
                          _DocFilter.invoices => l10n.filterInvoices,
                          _DocFilter.estimates => l10n.filterEstimates,
                        }),
                        selected: f == _filter,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _filter = f),
                      ),
                  ],
                ),
                Space.gapSm,
                for (final d in shown) ...[
                  DocumentTile(document: d, today: today),
                  Space.gapSm,
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _open(Uri uri) async {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> _copy(BuildContext context, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.l10n.clientCopied)));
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

/// Small muted heading above a section.
class _SectionTitle extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: context.text.labelLarge?.copyWith(
      color: context.colors.onSurfaceVariant,
    ),
  );
}

/// Round button under the name: call, email, map.
class _QuickAction extends StatelessWidget {
  const new({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: Space.sm),
    child: Column(
      children: [
        IconButton.filledTonal(
          onPressed: onTap,
          tooltip: label,
          iconSize: 22,
          style: IconButton.styleFrom(minimumSize: const Size(52, 52)),
          icon: Icon(icon),
        ),
        Space.gapXs,
        Text(label, style: context.text.labelMedium),
      ],
    ),
  );
}

/// A count in the row under the balance.
class _Figure extends StatelessWidget {
  const new({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md - Space.xxs,
        vertical: Space.sm + Space.xxs,
      ),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: Corners.lgBorder,
        border: Border.all(color: context.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: context.text.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
  );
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
            if (statement.invoicedMinor > 0) ...[
              Space.gapMd,
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (statement.paidMinor / statement.invoicedMinor).clamp(
                    0,
                    1,
                  ),
                  minHeight: 8,
                  color: context.colors.tertiaryContainer,
                  backgroundColor: ink.withValues(alpha: 0.22),
                ),
              ),
            ],
            Space.gapSm,
            Text(
              [
                l10n.clientInvoicedTotal(money(statement.invoicedMinor)),
                if (statement.paidMinor > 0)
                  l10n.clientPaidAmount(money(statement.paidMinor)),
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
