import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/document.dart';
import '../../invoicing_routes.dart';
import '../format/amounts.dart';
import '../widgets/document_labels.dart';
import 'documents_cubit.dart';

/// Home: what is owed, then every estimate and invoice.
class DocumentsPage extends StatelessWidget {
  const new({super.key});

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
                      Space.lg,
                      Space.lg,
                      0,
                    ),
                    sliver: SliverList.list(
                      children: [
                        if (state.profile != null)
                          Text(
                            state.profile!.name,
                            style: context.text.bodyMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        Text(
                          l10n.homeTitle,
                          style: context.text.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Space.gapMd,
                        _SummaryCard(state: state),
                        Space.gapLg,
                        if (!state.isEmpty) ...[
                          SearchBar(
                            hintText: l10n.homeSearchHint,
                            leading: const Icon(Icons.search),
                            elevation: const WidgetStatePropertyAll(0),
                            onChanged: context.read<DocumentsCubit>().setQuery,
                          ),
                          Space.gapSm,
                        ],
                        _Filters(selected: state.filter),
                        Space.gapMd,
                      ],
                    ),
                  ),
                  ..._list(context, state),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: Space.xxl * 2.5),
                  ),
                ],
              ),
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: const _CreateButtons(),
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
        SliverFillRemaining(
          hasScrollBody: false,
          // Keeps the text clear of the floating create buttons.
          child: Padding(
            padding: const EdgeInsets.only(bottom: _createButtonsSpace),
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

class _SummaryCard extends StatelessWidget {
  const new({required this.state});

  final DocumentsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final summary = state.summary;
    final currency = state.currencyCode;
    final ink = context.colors.onInverseSurface;
    final month = DateFormat.MMMM().format(state.today ?? DateTime.now());

    Widget tile(String label, int minor, {bool alert = false}) => Expanded(
      child: Semantics(
        container: true,
        child: Container(
          padding: const EdgeInsets.all(Space.md - Space.xs),
          decoration: BoxDecoration(
            color: ink.withValues(alpha: 0.08),
            borderRadius: Corners.mdBorder,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: context.text.labelMedium?.copyWith(
                  color: alert && minor > 0
                      ? context.colors.errorContainer
                      : ink.withValues(alpha: 0.75),
                ),
              ),
              Space.gapXs,
              Text(
                Amounts.money(minor, currency),
                style: context.text.titleMedium?.copyWith(
                  color: ink,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(Space.lg - Space.xs),
      decoration: BoxDecoration(
        color: context.colors.inverseSurface,
        borderRadius: Corners.lgBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.homeOutstanding,
            style: context.text.labelLarge?.copyWith(
              color: ink.withValues(alpha: 0.75),
            ),
          ),
          Space.gapXs,
          Text(
            Amounts.money(summary.outstandingMinor, currency),
            style: context.text.displaySmall?.copyWith(
              color: ink,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          Space.gapMd,
          // Equal heights even when a label wraps (large text sizes).
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                tile(l10n.homePaidIn(month), summary.paidThisMonthMinor),
                Space.gapSm,
                tile(l10n.statusOverdue, summary.overdueMinor, alert: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  const new({required this.selected});

  final DocumentFilter selected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<DocumentsCubit>();
    String label(DocumentFilter f) => switch (f) {
      DocumentFilter.all => l10n.filterAll,
      DocumentFilter.estimates => l10n.filterEstimates,
      DocumentFilter.invoices => l10n.filterInvoices,
      DocumentFilter.unpaid => l10n.filterUnpaid,
    };
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final f in DocumentFilter.values) ...[
            ChoiceChip(
              label: Text(label(f)),
              selected: f == selected,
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

class DocumentTile extends StatelessWidget {
  const new({required this.document, required this.today, super.key});

  final Document document;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final (chipBg, chipInk) = context.statusColors(document, today);
    final isInvoice = !document.isEstimate;
    final date = DateFormat.MMMd().format(document.issueDate);

    return Material(
      color: context.colors.surfaceContainerLow,
      borderRadius: Corners.lgBorder,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(InvoicingRoutes.view(document.id)),
        child: Padding(
          padding: const EdgeInsets.all(Space.md - Space.xxs),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isInvoice
                      ? context.colors.primaryContainer
                      : context.colors.surfaceContainerHighest,
                  borderRadius: Corners.mdBorder,
                ),
                child: Icon(
                  switch (document.kind) {
                    DocumentKind.invoice => Icons.receipt_long_outlined,
                    DocumentKind.estimate => Icons.request_quote_outlined,
                    DocumentKind.creditNote => Icons.undo,
                  },
                  color: isInvoice
                      ? context.colors.onPrimaryContainer
                      : context.colors.onSurfaceVariant,
                  semanticLabel: context.kindName(document.kind),
                ),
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
                    Amounts.money(
                      document.totals.totalMinor,
                      document.currencyCode,
                    ),
                    style: context.text.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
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
                      borderRadius: Corners.smBorder,
                    ),
                    child: Text(
                      context.statusName(document, today),
                      style: context.text.labelSmall?.copyWith(
                        color: chipInk,
                        fontWeight: FontWeight.w600,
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

/// Height the floating create buttons cover, plus breathing room.
const double _createButtonsSpace = 96;

class _CreateButtons extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxContentWidth),
        child: Row(
          children: [
            Expanded(
              // Opaque, so the list scrolling underneath never shows through.
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: Corners.smBorder,
                ),
                child: AppButton.secondary(
                  label: l10n.docEstimate,
                  icon: Icons.add,
                  expand: true,
                  onPressed: () => context.push(
                    InvoicingRoutes.create(DocumentKind.estimate),
                  ),
                ),
              ),
            ),
            Space.gapSm,
            Expanded(
              child: AppButton(
                label: l10n.docInvoice,
                icon: Icons.add,
                expand: true,
                onPressed: () =>
                    context.push(InvoicingRoutes.create(DocumentKind.invoice)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
