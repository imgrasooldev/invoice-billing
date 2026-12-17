import 'dart:async';

import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../domain/entities/client.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import 'client_sheets.dart';

/// Every client, searchable; tap to edit, button to add.
class ClientsPage extends StatefulWidget {
  const new({required this.clients, super.key});

  final ClientRepository clients;

  @override
  State<ClientsPage> createState() => _ClientsPageState();
}

class _ClientsPageState extends State<ClientsPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navClients)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(showClientForm(context, widget.clients)),
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: Text(l10n.clientNew),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxContentWidth),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.md,
                  Space.sm,
                  Space.md,
                  Space.sm,
                ),
                child: SearchBar(
                  hintText: l10n.clientSearchHint,
                  leading: const Icon(Icons.search),
                  elevation: const WidgetStatePropertyAll(0),
                  onChanged: (q) => setState(() => _query = q),
                ),
              ),
              Expanded(
                child: StreamBuilder<List<Client>>(
                  stream: widget.clients.watchClients(query: _query),
                  builder: (context, snapshot) {
                    final list = snapshot.data;
                    if (snapshot.hasError) {
                      return ErrorView(title: l10n.errorStorage);
                    }
                    if (list == null) return const LoadingView();
                    if (list.isEmpty) {
                      return EmptyView(
                        icon: Icons.people_outline,
                        title: _query.isEmpty
                            ? l10n.clientsEmptyTitle
                            : l10n.clientsNoResults,
                        message: _query.isEmpty
                            ? l10n.clientsEmptyMessage
                            : null,
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: Space.xxl * 2),
                      itemCount: list.length,
                      itemBuilder: (context, i) => ClientTile(
                        key: ValueKey(list[i].id),
                        client: list[i],
                        onTap: () => unawaited(
                          showClientForm(
                            context,
                            widget.clients,
                            client: list[i],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
