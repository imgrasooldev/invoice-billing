import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../clients/client_sheets.dart';
import '../format/amounts.dart';
import '../preview/payment_sheet.dart';
import '../widgets/document_labels.dart';
import 'documents_cubit.dart';

/// Home: what is owed, shortcuts, then every document by status.
class DocumentsPage extends StatelessWidget {
  const new({this.clients, super.key});

  /// For the "Client" shortcut; without it the shortcut is hidden.
  final ClientRepository? clients;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<DocumentsCubit>().state;

    return BlocListener<DocumentsCubit, DocumentsState>(
      listenWhen: (a, b) => b.repeatsMade > 0 && a.repeatsMade != b.repeatsMade,
      listener: (context, state) =>
          context.showMessage(l10n.repeatMade(state.repeatsMade)),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.lg,
                      Space.md,
                      Space.lg,
                      0,
                    ),
                    sliver: SliverList.list(
                      children: [
                        _Header(state: state),
                        Space.gapMd,
                        _OwedCard(state: state),
                        Space.gapMd,
                        _Shortcuts(state: state, clients: clients),
                        Space.gapLg,
                        if (state.showSearch) ...[
                          SearchBar(
                            autoFocus: true,
                            hintText: l10n.homeSearchHint,
                            leading: const Icon(Icons.search),
                            elevation: const WidgetStatePropertyAll(0),
                            onChanged: context.read<DocumentsCubit>().setQuery,
                          ),
                          Space.gapSm,
                        ],
                        if (!state.isEmpty) _Filters(state: state),
                        Space.gapMd,
                      ],
                    ),
                  ),
                  ..._list(context, state),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: _createButtonSpace),
                  ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'new-invoice',
          onPressed: () =>
              context.push(InvoicingRoutes.create(DocumentKind.invoice)),
          icon: const Icon(Icons.add),
          label: Text(l10n.homeNewInvoice),
        ),
      ),
    );
  }

  List<Widget> _list(BuildContext context, DocumentsState state) {
    final l10n = context.l10n;
    if (state.status == DocumentsStatus.loading) {
      return const [SliverFillRemaining(child: LoadingView())];
    }
    if (state.status == DocumentsStatus.failure) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(title: l10n.errorStorage),
        ),
      ];
    }
    if (state.isEmpty || state.visible.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.lg),
            child: EmptyView(
              icon: Icons.receipt_long_outlined,
              title: state.isEmpty ? l10n.homeEmptyTitle : l10n.homeFilterEmpty,
              message: state.isEmpty ? l10n.homeEmptyMessage : null,
            ),
          ),
        ),
      ];
    }
    final docs = state.visible;
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: Space.lg),
        sliver: SliverList.separated(
          itemCount: docs.length,
          separatorBuilder: (_, _) => Space.gapSm,
          itemBuilder: (context, i) => DocumentTile(
            key: ValueKey(docs[i].id),
            document: docs[i],
            today: state.today ?? DateTime.now(),
          ),
        ),
      ),
    ];
  }
}

/// Room under the list so the floating button never hides the last row.
const double _createButtonSpace = 96;

/// Initials of the first two words: `Sophie Byrne` → `SB`.
String initialsOf(String name) => name
    .split(RegExp(r'\s+'))
    .where((w) => w.isNotEmpty)
    .take(2)
    .map((w) => w.characters.first.toUpperCase())
    .join();

/// Business mark, greeting and name, and the search button.
class _Header extends StatelessWidget {
  const new({required this.state});

  final DocumentsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = state.profile;
    final hour = DateTime.now().hour;
    final part = hour < 12
        ? 'morning'
        : hour < 18
        ? 'afternoon'
        : 'evening';
    final name = profile?.name ?? '';
    final logo = profile?.logoPng;

    return Row(
      children: [
        ExcludeSemantics(
          child: Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: logo == null
                  ? context.colors.inverseSurface
                  : context.colors.surfaceContainerLowest,
              borderRadius: Corners.mdBorder,
            ),
            child: logo != null
                ? Image.memory(logo, fit: BoxFit.contain)
                : Text(
                    initialsOf(name),
                    style: context.text.titleSmall?.copyWith(
                      color: context.colors.onInverseSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
          ),
        ),
        Space.gapMd,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.homeGreeting(part),
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        IconButton.outlined(
          tooltip: l10n.timeTitle,
          icon: const Icon(Icons.timer_outlined),
          onPressed: () => unawaited(context.push(InvoicingRoutes.time)),
        ),
        if (!state.isEmpty) ...[
          Space.gapXs,
          IconButton.outlined(
            tooltip: l10n.homeSearchHint,
            isSelected: state.showSearch,
            icon: const Icon(Icons.search),
            onPressed: context.read<DocumentsCubit>().toggleSearch,
          ),
        ],
      ],
    );
  }
}

/// What clients owe, with a bar of paid (this month) against overdue.
class _OwedCard extends StatelessWidget {
  const new({required this.state});

  final DocumentsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final summary = state.summary;
    final currency = state.currencyCode;
    final ink = context.colors.onInverseSurface;
    final muted = ink.withValues(alpha: 0.72);
    final paidColor = context.colors.tertiaryContainer;
    final overdueColor = context.colors.errorContainer;
    final overdueCount = state.count(DocumentFilter.overdue);
    final month = DateFormat.MMMM().format(state.today ?? DateTime.now());

    final whole = summary.paidThisMonthMinor + summary.outstandingMinor;
    final paid = whole == 0 ? 0 : summary.paidThisMonthMinor * 1000 ~/ whole;
    final overdue = whole == 0 ? 0 : summary.overdueMinor * 1000 ~/ whole;
    final rest = whole == 0 ? 1000 : 1000 - paid - overdue;

    Widget legend(Color dot, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        Space.gapXs,
        Flexible(
          child: Text(
            text,
            style: context.text.labelSmall?.copyWith(color: muted),
          ),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.all(Space.lg - Space.xs),
      decoration: BoxDecoration(
        color: context.colors.inverseSurface,
        borderRadius: Corners.xlBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.homeOutstanding,
                  style: context.text.labelLarge?.copyWith(color: muted),
                ),
              ),
              if (overdueCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Space.sm,
                    vertical: Space.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: ink.withValues(alpha: 0.1),
                    borderRadius: Corners.pillBorder,
                  ),
                  child: Text(
                    l10n.homeOverdueCount(overdueCount),
                    style: context.text.labelSmall?.copyWith(
                      color: overdueColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          Space.gapXs,
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Amounts.money(summary.outstandingMinor, currency),
              style: context.text.displaySmall?.copyWith(
                color: ink,
                fontWeight: FontWeight.w800,
                letterSpacing: -1,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          Space.gapMd,
          ExcludeSemantics(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 8,
                child: Row(
                  // Empty coloured boxes take the row's height only so.
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (paid > 0)
                      Expanded(
                        flex: paid,
                        child: ColoredBox(color: paidColor),
                      ),
                    if (overdue > 0)
                      Expanded(
                        flex: overdue,
                        child: ColoredBox(color: overdueColor),
                      ),
                    if (rest > 0)
                      Expanded(
                        flex: rest,
                        child: ColoredBox(color: ink.withValues(alpha: 0.22)),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Space.gapSm,
          Wrap(
            spacing: Space.md,
            runSpacing: Space.xs,
            children: [
              legend(
                paidColor,
                '${l10n.homePaidIn(month)} '
                '${Amounts.money(summary.paidThisMonthMinor, currency)}',
              ),
              legend(
                overdueColor,
                '${l10n.statusOverdue} '
                '${Amounts.money(summary.overdueMinor, currency)}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Big shortcuts: invoice, estimate, payment received, client.
class _Shortcuts extends StatelessWidget {
  const new({required this.state, required this.clients});

  final DocumentsState state;
  final ClientRepository? clients;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    final clients = this.clients;

    final items = <(String, IconData, Color, Color, VoidCallback)>[
      (
        l10n.docInvoice,
        Icons.receipt_long_outlined,
        c.primaryContainer,
        c.onPrimaryContainer,
        () => unawaited(
          context.push(InvoicingRoutes.create(DocumentKind.invoice)),
        ),
      ),
      (
        l10n.docEstimate,
        Icons.request_quote_outlined,
        c.secondaryContainer,
        c.onSecondaryContainer,
        () => unawaited(
          context.push(InvoicingRoutes.create(DocumentKind.estimate)),
        ),
      ),
      (
        l10n.homeShortcutPayment,
        Icons.payments_outlined,
        c.tertiaryContainer,
        c.onTertiaryContainer,
        () => unawaited(_recordPayment(context)),
      ),
      if (clients != null)
        (
          l10n.homeShortcutClient,
          Icons.person_add_alt_1_outlined,
          c.surfaceContainerHighest,
          c.onSurface,
          () => unawaited(showClientForm(context, clients)),
        ),
    ];

    return Row(
      children: [
        for (final (i, (label, icon, tint, onTint, onTap))
            in items.indexed) ...[
          if (i > 0) Space.gapSm,
          Expanded(
            child: Material(
              color: c.surfaceContainerLowest,
              shape: RoundedRectangleBorder(
                borderRadius: Corners.lgBorder,
                side: BorderSide(color: c.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 80),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: Space.sm,
                      horizontal: Space.xs,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: tint,
                            borderRadius: Corners.mdBorder,
                          ),
                          child: Icon(icon, size: 20, color: onTint),
                        ),
                        Space.gapXs,
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// Pick an unpaid invoice, then record what came in.
  Future<void> _recordPayment(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<DocumentsCubit>();
    final open = state.outstanding;
    if (open.isEmpty) {
      context.showMessage(l10n.homeNothingOwed);
      return;
    }
    final invoice = open.length == 1
        ? open.single
        : await showModalBottomSheet<Document>(
            context: context,
            showDragHandle: true,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (sheetContext) => SafeArea(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(
                  Space.lg,
                  0,
                  Space.lg,
                  Space.lg,
                ),
                children: [
                  Text(
                    l10n.homePickInvoice,
                    style: sheetContext.text.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Space.gapMd,
                  for (final d in open) ...[
                    DocumentTile(
                      document: d,
                      today: state.today ?? DateTime.now(),
                      onTap: () => Navigator.of(sheetContext).pop(d),
                    ),
                    Space.gapSm,
                  ],
                ],
              ),
            ),
          );
    if (invoice == null || !context.mounted) return;
    final entry = await showRecordPaymentSheet(context, invoice);
    if (entry == null) return;
    final ok = await cubit.recordPayment(invoice, entry);
    if (!context.mounted) return;
    context.showMessage(
      ok ? l10n.homePaymentSaved : l10n.errorStorage,
      isError: !ok,
    );
  }
}

class _Filters extends StatelessWidget {
  const new({required this.state});

  final DocumentsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DocumentsCubit>();
    String label(DocumentFilter f) => switch (f) {
      DocumentFilter.all => l10n.filterAll,
      DocumentFilter.unpaid => l10n.filterUnpaid,
      DocumentFilter.overdue => l10n.statusOverdue,
      DocumentFilter.paid => l10n.statusPaid,
      DocumentFilter.invoices => l10n.filterInvoices,
      DocumentFilter.estimates => l10n.filterEstimates,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (final f in DocumentFilter.values) ...[
            ChoiceChip(
              label: Text('${label(f)}  ${state.count(f)}'),
              selected: f == state.filter,
              showCheckmark: false,
              onSelected: (_) => cubit.setFilter(f),
            ),
            Space.gapSm,
          ],
        ],
      ),
    );
  }
}

/// One document in a list: client, number and date, amount and status.
class DocumentTile extends StatelessWidget {
  const new({
    required this.document,
    required this.today,
    this.onTap,
    super.key,
  });

  final Document document;
  final DateTime today;

  /// Defaults to opening the document.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (chipBg, chipInk) = context.statusColors(document, today);
    final (avatarBg, avatarInk) = avatarColors(context, document.clientName);
    final date = DateFormat.MMMd().format(document.issueDate);
    // An unpaid invoice shows what is still owed; others their total.
    final amount = document.isOutstanding
        ? document.balanceMinor
        : document.totals.totalMinor;

    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: Corners.lgBorder,
        side: BorderSide(color: context.colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap:
            onTap ??
            () => unawaited(context.push(InvoicingRoutes.view(document.id))),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md - Space.xxs,
            vertical: Space.md - Space.xs,
          ),
          child: Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: avatarBg,
                    foregroundColor: avatarInk,
                    child: Text(
                      initialsOf(document.clientName),
                      semanticsLabel: '',
                      style: context.text.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -4,
                    bottom: -4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: context.colors.surfaceContainerLowest,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        switch (document.kind) {
                          DocumentKind.invoice => Icons.receipt_long,
                          DocumentKind.estimate => Icons.request_quote,
                          DocumentKind.creditNote => Icons.undo,
                        },
                        size: 13,
                        color: context.colors.onSurfaceVariant,
                        semanticLabel: context.kindName(document.kind),
                      ),
                    ),
                  ),
                ],
              ),
              Space.gapMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.clientName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Space.gapXs,
                    Text(
                      '${document.number} · $date',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Space.gapSm,
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    Amounts.money(amount, document.currencyCode),
                    style: context.text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Space.gapXs,
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Space.sm,
                      vertical: Space.xxs,
                    ),
                    decoration: BoxDecoration(
                      color: chipBg,
                      borderRadius: Corners.pillBorder,
                    ),
                    child: Text(
                      context.statusName(document, today),
                      style: context.text.labelSmall?.copyWith(
                        color: chipInk,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
