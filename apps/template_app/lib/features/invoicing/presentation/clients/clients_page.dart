import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/client_overview.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../format/amounts.dart';
import 'client_sheets.dart';

enum ClientFilter { all, owing, overdue }

enum ClientSort { name, owed, recent }

/// Every client with what they owe: totals on top, filters for who owes
/// and who is late, sorting, search; tap one for the full picture.
class ClientsPage extends StatefulWidget {
  const new({
    required this.clients,
    required this.documents,
    required this.profiles,
    super.key,
  });

  final ClientRepository clients;
  final DocumentRepository documents;
  final BusinessProfileRepository profiles;

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  String _query = '';
  ClientFilter _filter = ClientFilter.all;
  ClientSort _sort = ClientSort.name;

  late final Stream<List<Document>> _docs = widget.documents.watchDocuments();
  late final Stream<BusinessProfile?> _profile = widget.profiles.watchProfile();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navClients),
        actions: [
          PopupMenuButton<ClientSort>(
            tooltip: l10n.clientsSort,
            icon: const Icon(Icons.sort),
            initialValue: _sort,
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => [
              for (final s in ClientSort.values)
                PopupMenuItem(
                  value: s,
                  child: Text(switch (s) {
                    ClientSort.name => l10n.clientsSortName,
                    ClientSort.owed => l10n.clientsSortOwed,
                    ClientSort.recent => l10n.clientsSortRecent,
                  }),
                ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(showClientForm(context, widget.clients)),
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: Text(l10n.clientNew),
      ),
      body: StreamBuilder<BusinessProfile?>(
        stream: _profile,
        builder: (context, profileSnap) => StreamBuilder<List<Document>>(
          stream: _docs,
          builder: (context, docSnap) => StreamBuilder<List<Client>>(
            stream: widget.clients.watchClients(query: _query),
            builder: (context, snapshot) {
              if (snapshot.hasError || docSnap.hasError) {
                return ErrorView(title: l10n.errorStorage);
              }
              final list = snapshot.data;
              final docs = docSnap.data;
              if (list == null || docs == null) return const LoadingView();
              return _content(
                context,
                list,
                docs,
                profileSnap.data?.currencyCode ?? 'EUR',
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context,
    List<Client> clients,
    List<Document> docs,
    String currency,
  ) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final all = [
      for (final c in clients)
        ClientOverview.of(
          client: c,
          documents: docs,
          today: today,
          currencyCode: currency,
        ),
    ];
    int count(ClientFilter f) => all.where((o) => _keeps(f, o)).length;
    final shown = all.where((o) => _keeps(_filter, o)).toList()
      ..sort(switch (_sort) {
        ClientSort.name => (a, b) => a.client.name.toLowerCase().compareTo(
          b.client.name.toLowerCase(),
        ),
        ClientSort.owed => (a, b) => b.owedMinor.compareTo(a.owedMinor),
        ClientSort.recent =>
          (a, b) => (b.lastActivity ?? DateTime(0)).compareTo(
            a.lastActivity ?? DateTime(0),
          ),
      });
    final owed = all.fold(0, (sum, o) => sum + o.owedMinor);
    final overdue = all.fold(0, (sum, o) => sum + o.overdueMinor);
    final searching = _query.isNotEmpty;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
        child: CustomScrollView(
          slivers: [
            if (!searching && all.isNotEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.xs,
                  Space.md,
                  Space.md,
                ),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      _Stat(
                        label: l10n.clientsStatCount,
                        value: '${all.length}',
                        icon: Icons.people_alt_outlined,
                      ),
                      Space.gapSm,
                      _Stat(
                        label: l10n.clientsFilterOwing,
                        value: Amounts.money(owed, currency),
                        icon: Icons.account_balance_wallet_outlined,
                      ),
                      Space.gapSm,
                      _Stat(
                        label: l10n.statusOverdue,
                        value: Amounts.money(overdue, currency),
                        icon: Icons.schedule,
                        alert: overdue > 0,
                      ),
                    ],
                  ),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: Space.md),
              sliver: SliverToBoxAdapter(
                child: SearchBar(
                  hintText: l10n.clientSearchHint,
                  leading: const Icon(Icons.search),
                  elevation: const WidgetStatePropertyAll(0),
                  onChanged: (q) => setState(() => _query = q),
                ),
              ),
            ),
            if (all.isNotEmpty)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.md,
                  Space.md,
                  Space.sm,
                ),
                sliver: SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    child: Row(
                      children: [
                        for (final f in ClientFilter.values) ...[
                          ChoiceChip(
                            label: Text(
                              '${switch (f) {
                                ClientFilter.all => l10n.filterAll,
                                ClientFilter.owing => l10n.clientsFilterOwing,
                                ClientFilter.overdue => l10n.statusOverdue,
                              }}  ${count(f)}',
                            ),
                            selected: f == _filter,
                            showCheckmark: false,
                            onSelected: (_) => setState(() => _filter = f),
                          ),
                          Space.gapSm,
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            if (shown.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyView(
                  icon: Icons.people_outline,
                  title: all.isEmpty && !searching
                      ? l10n.clientsEmptyTitle
                      : l10n.clientsNoResults,
                  message: all.isEmpty && !searching
                      ? l10n.clientsEmptyMessage
                      : null,
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.xs,
                  Space.md,
                  Space.xxl * 2,
                ),
                sliver: SliverList.separated(
                  itemCount: shown.length,
                  separatorBuilder: (_, _) => Space.gapSm,
                  itemBuilder: (context, i) => ClientTile(
                    key: ValueKey(shown[i].client.id),
                    client: shown[i].client,
                    overview: shown[i],
                    onTap: () => unawaited(
                      context.push(InvoicingRoutes.client(shown[i].client.id)),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static bool _keeps(ClientFilter f, ClientOverview o) => switch (f) {
    ClientFilter.all => true,
    ClientFilter.owing => o.owes,
    ClientFilter.overdue => o.isOverdue,
  };
}

/// One figure in the row on top.
class _Stat extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    required this.icon,
    this.alert = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool alert;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (bg, ink) = alert
        ? (c.errorContainer, c.onErrorContainer)
        : (c.surfaceContainerLowest, c.onSurface);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(Space.md - Space.xxs),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: Corners.lgBorder,
          border: alert ? null : Border.all(color: c.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: alert ? ink : c.primary),
            Space.gapSm,
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                maxLines: 1,
                style: context.text.titleMedium?.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodySmall?.copyWith(
                color: alert ? ink : c.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
