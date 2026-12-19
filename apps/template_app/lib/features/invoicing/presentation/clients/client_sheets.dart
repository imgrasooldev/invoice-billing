import 'dart:async';

import 'package:intl/intl.dart';
import 'package:kit_core/kit_core.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/client_overview.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../format/amounts.dart';
import '../home/documents_page.dart' show initialsOf;
import '../widgets/field_group.dart';

/// Pick a client (searchable), or add a new one. Returns the chosen client.
Future<Client?> showClientPicker(
  BuildContext context,
  ClientRepository clients,
) => showModalBottomSheet<Client>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => _ClientPicker(clients: clients),
);

/// Create ([client] null) or edit a client. Returns the saved client.
Future<Client?> showClientForm(
  BuildContext context,
  ClientRepository clients, {
  Client? client,
}) => showModalBottomSheet<Client>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => _ClientForm(clients: clients, client: client),
);

class _ClientPicker extends StatefulWidget {
  const new({required this.clients});

  final ClientRepository clients;

  @override
  State<_ClientPicker> createState() => _ClientPickerState();
}

class _ClientPickerState extends State<_ClientPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.8,
      maxChildSize: 0.95,
      builder: (context, scroll) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(Space.md, 0, Space.md, Space.sm),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.clientPickTitle,
                    style: context.text.titleLarge,
                  ),
                ),
                TextButton.icon(
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    final created = await showClientForm(
                      context,
                      widget.clients,
                    );
                    if (created != null) navigator.pop(created);
                  },
                  icon: const Icon(Icons.person_add_alt_1_outlined),
                  label: Text(l10n.clientNew),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            child: SearchBar(
              hintText: l10n.clientSearchHint,
              leading: const Icon(Icons.search),
              elevation: const WidgetStatePropertyAll(0),
              onChanged: (q) => setState(() => _query = q),
            ),
          ),
          Space.gapSm,
          Expanded(
            child: StreamBuilder<List<Client>>(
              stream: widget.clients.watchClients(query: _query),
              builder: (context, snapshot) {
                final list = snapshot.data;
                if (list == null) return const LoadingView();
                if (list.isEmpty) {
                  return EmptyView(
                    icon: Icons.people_outline,
                    title: _query.isEmpty
                        ? l10n.clientsEmptyTitle
                        : l10n.clientsNoResults,
                  );
                }
                return ListView.separated(
                  controller: scroll,
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    0,
                    Space.md,
                    Space.lg,
                  ),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => Space.gapSm,
                  itemBuilder: (context, i) => ClientTile(
                    client: list[i],
                    onTap: () => Navigator.of(context).pop(list[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// The soft colour pair a name always gets, for its avatar anywhere.
(Color, Color) avatarColors(BuildContext context, String name) {
  final c = context.colors;
  final palette = [
    (c.primaryContainer, c.onPrimaryContainer),
    (c.tertiaryContainer, c.onTertiaryContainer),
    (c.secondaryContainer, c.onSecondaryContainer),
  ];
  final sum = name.trim().toLowerCase().codeUnits.fold(0, (a, b) => a + b);
  return palette[sum % palette.length];
}

/// A client's initials on a soft colour of their own, the same colour
/// wherever they appear, so a long list is easy to scan.
class ClientAvatar extends StatelessWidget {
  const new({required this.name, this.radius = 22, super.key});

  final String name;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final (bg, ink) = avatarColors(context, name);
    return CircleAvatar(
      radius: radius,
      backgroundColor: bg,
      foregroundColor: ink,
      child: Text(
        initialsOf(name),
        semanticsLabel: '',
        style: (radius > 30 ? context.text.titleLarge : context.text.labelLarge)
            ?.copyWith(fontWeight: FontWeight.w700, color: ink),
      ),
    );
  }
}

/// A client in a list: who, how much work, and what they still owe.
/// Without [overview] (pickers), it shows how to reach them instead.
class ClientTile extends StatelessWidget {
  const new({
    required this.client,
    required this.onTap,
    this.overview,
    super.key,
  });

  final Client client;
  final VoidCallback onTap;
  final ClientOverview? overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;
    final contact = [
      client.email,
      client.phone,
      client.address.split('\n').first,
    ].firstWhere((s) => s.isNotEmpty, orElse: () => '');
    final last = o?.lastActivity;
    final date = last == null ? '' : DateFormat.MMMd().format(last);
    final detail = o == null || last == null
        ? contact
        : o.invoiceCount == 0
        ? l10n.clientEstimateSummary(o.estimateCount, date)
        : l10n.clientWorkSummary(o.invoiceCount, date);

    Widget? trailing;
    if (o != null && o.invoiceCount > 0) {
      final (bg, ink) = o.isOverdue
          ? (context.colors.errorContainer, context.colors.onErrorContainer)
          : o.owes
          ? (context.colors.primaryContainer, context.colors.onPrimaryContainer)
          : (
              context.colors.tertiaryContainer,
              context.colors.onTertiaryContainer,
            );
      trailing = Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (o.owes)
            Text(
              Amounts.money(o.owedMinor, o.currencyCode),
              style: context.text.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          if (o.owes) Space.gapXs,
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: Space.sm,
              vertical: Space.xxs,
            ),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: Corners.pillBorder,
            ),
            child: Text(
              o.isOverdue
                  ? l10n.statusOverdue
                  : o.owes
                  ? l10n.clientOwes
                  : l10n.clientPaidUp,
              style: context.text.labelSmall?.copyWith(
                color: ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      );
    }

    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: Corners.lgBorder,
        side: BorderSide(color: context.colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md - Space.xxs,
            vertical: Space.md - Space.xs,
          ),
          child: Row(
            children: [
              ClientAvatar(name: client.name),
              Space.gapMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      client.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (detail.isNotEmpty) ...[
                      Space.gapXs,
                      Text(
                        detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[Space.gapSm, trailing],
            ],
          ),
        ),
      ),
    );
  }
}

class _ClientForm extends StatefulWidget {
  const new({required this.clients, this.client});

  final ClientRepository clients;
  final Client? client;

  @override
  State<_ClientForm> createState() => _ClientFormState();
}

class _ClientFormState extends State<_ClientForm> {
  late var _draft = ClientDraft(
    id: widget.client?.id,
    name: widget.client?.name ?? '',
    email: widget.client?.email ?? '',
    phone: widget.client?.phone ?? '',
    address: widget.client?.address ?? '',
    vatNumber: widget.client?.vatNumber ?? '',
  );
  Map<String, String> _errors = const {};
  bool _saving = false;

  ClientDraft _with({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? vatNumber,
  }) => ClientDraft(
    id: _draft.id,
    name: name ?? _draft.name,
    email: email ?? _draft.email,
    phone: phone ?? _draft.phone,
    address: address ?? _draft.address,
    vatNumber: vatNumber ?? _draft.vatNumber,
  );

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final l10n = context.l10n;
    final navigator = Navigator.of(context);
    final result = await widget.clients.saveClient(_draft);
    if (!mounted) return;
    setState(() => _saving = false);
    switch (result.failureOrNull) {
      case null:
        navigator.pop(result.valueOrNull);
      case ValidationFailure(:final fieldErrors):
        setState(() => _errors = fieldErrors);
      case final failure:
        context.showMessage(failure.localized(l10n), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? error(String field) => switch (_errors[field]) {
      ClientDraft.nameRequired => l10n.clientNameRequired,
      ClientDraft.nameTooLong => l10n.clientNameTooLong(
        ClientDraft.nameMaxLength,
      ),
      ClientDraft.emailInvalid => l10n.clientEmailInvalid,
      _ => null,
    };

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(Space.lg, 0, Space.lg, Space.lg),
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.client == null ? l10n.clientNew : l10n.clientEdit,
                style: context.text.titleLarge,
              ),
              Space.gapMd,
              FieldGroup(
                children: [
                  GroupTextField(
                    label: l10n.clientNameLabel,
                    initial: _draft.name,
                    autofocus: widget.client == null,
                    errorText: error('name'),
                    textCapitalization: TextCapitalization.words,
                    autofillHints: const [AutofillHints.name],
                    textInputAction: TextInputAction.next,
                    onChanged: (v) => setState(() {
                      _draft = _with(name: v);
                      _errors = Map.of(_errors)..remove('name');
                    }),
                  ),
                  GroupTextField(
                    label: l10n.clientEmailLabel,
                    initial: _draft.email,
                    errorText: error('email'),
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    textInputAction: TextInputAction.next,
                    onChanged: (v) => setState(() {
                      _draft = _with(email: v);
                      _errors = Map.of(_errors)..remove('email');
                    }),
                  ),
                  GroupTextField(
                    label: l10n.clientPhoneLabel,
                    initial: _draft.phone,
                    keyboardType: TextInputType.phone,
                    autofillHints: const [AutofillHints.telephoneNumber],
                    textInputAction: TextInputAction.next,
                    onChanged: (v) => _draft = _with(phone: v),
                  ),
                  GroupTextField(
                    label: l10n.clientAddressLabel,
                    initial: _draft.address,
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    autofillHints: const [AutofillHints.fullStreetAddress],
                    onChanged: (v) => _draft = _with(address: v),
                  ),
                ],
              ),
              Space.gapMd,
              FieldGroup(
                footer: l10n.clientVatHint,
                children: [
                  GroupTextField(
                    label: l10n.clientVatLabel,
                    initial: _draft.vatNumber,
                    keyboardType: TextInputType.visiblePassword,
                    textCapitalization: TextCapitalization.characters,
                    onChanged: (v) => _draft = _with(vatNumber: v),
                  ),
                ],
              ),
              Space.gapLg,
              AppButton(
                label: l10n.actionSave,
                expand: true,
                isLoading: _saving,
                onPressed: () => unawaited(_save()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
