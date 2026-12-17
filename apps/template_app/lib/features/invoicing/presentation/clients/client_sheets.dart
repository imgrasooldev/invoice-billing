import 'dart:async';

import 'package:kit_core/kit_core.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/client.dart';
import '../../domain/repositories/invoicing_repositories.dart';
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
                return ListView.builder(
                  controller: scroll,
                  itemCount: list.length,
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

/// One client row: initials, name and the first contact detail.
class ClientTile extends StatelessWidget {
  const new({required this.client, required this.onTap, super.key});

  final Client client;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final detail = [
      client.email,
      client.phone,
      client.address.split('\n').first,
    ].firstWhere((s) => s.isNotEmpty, orElse: () => '');
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: context.colors.primaryContainer,
        foregroundColor: context.colors.onPrimaryContainer,
        child: Text(client.initials, semanticsLabel: ''),
      ),
      title: Text(client.name),
      subtitle: detail.isEmpty
          ? null
          : Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis),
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
