import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kit_core/kit_core.dart';
import 'package:kit_ui/kit_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/l10n.dart';
import '../../../../shared/presentation/failure_message.dart';
import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/time_entry.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../../invoicing_routes.dart';
import '../clients/client_sheets.dart';
import '../format/amounts.dart';
import '../widgets/field_group.dart';
import 'time_billing.dart';

/// The timer, the hours not billed yet (by client) and the ones billed.
class TimePage extends StatefulWidget {
  const new({
    required this.time,
    required this.clients,
    required this.profiles,
    required this.billing,
    super.key,
  });

  final TimeEntryRepository time;
  final ClientRepository clients;
  final BusinessProfileRepository profiles;
  final TimeBilling billing;

  @override
  State<TimePage> createState() => _TimePageState();
}

class _TimePageState extends State<TimePage> {
  /// Who the next timer is for.
  Client? _client;
  String _note = '';
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _run<T>(Future<Result<T>> action) async {
    final result = await action;
    if (!mounted) return;
    if (result case Err(:final failure)) {
      context.showMessage(failure.localized(context.l10n), isError: true);
    }
  }

  Future<void> _start() async {
    await _run<TimeEntry>(widget.time.start(client: _client, note: _note));
    _noteController.clear();
    _note = '';
  }

  Future<void> _addManual() async {
    final added = await showModalBottomSheet<_ManualTime>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => _ManualTimeSheet(clients: widget.clients),
    );
    if (added == null) return;
    final d = added.day;
    // Typed-in time is placed from 8 o'clock that day.
    final start = DateTime(d.year, d.month, d.day, 8);
    await _run<TimeEntry>(
      widget.time.addEntry(
        startedAt: start,
        endedAt: start.add(Duration(minutes: added.minutes)),
        client: added.client,
        note: added.note,
      ),
    );
  }

  Future<void> _bill(List<TimeEntry> entries, BusinessProfile? profile) async {
    final l10n = context.l10n;
    final clientId = entries.first.clientId;
    var client = clientId == null
        ? null
        : (await widget.clients.getClient(clientId)).valueOrNull;
    if (!mounted) return;
    client ??= await showClientPicker(context, widget.clients);
    if (client == null || !mounted) return;
    final rate = await _askRate(TimeBilling.usualHourlyRate(profile), profile);
    if (rate == null || !mounted) return;
    final dates = DateFormat.yMMMd();
    final result = await widget.billing.bill(
      entries: entries,
      client: client,
      hourlyRateMinor: rate,
      unit: l10n.timeUnit,
      describe: (e) {
        final date = dates.format(e.startedAt.toLocal());
        return e.note.isEmpty ? l10n.timeLine(date) : '$date – ${e.note}';
      },
    );
    if (!mounted) return;
    switch (result) {
      case Ok(value: final invoiceId):
        unawaited(context.push(InvoicingRoutes.edit(invoiceId)));
      case Err(:final failure):
        context.showMessage(failure.localized(l10n), isError: true);
    }
  }

  Future<int?> _askRate(int usual, BusinessProfile? profile) {
    final l10n = context.l10n;
    final controller = TextEditingController(
      text: usual == 0 ? '' : Amounts.editable(usual, 2),
    );
    final symbol = NumberFormat.simpleCurrency(
      name: profile?.currencyCode ?? 'EUR',
    ).currencySymbol;
    return showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.timeHourlyRate),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            prefixText: '$symbol ',
            suffixText: '/ ${l10n.timeUnit}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(
              context,
              Amounts.parse(controller.text, decimals: 2) ?? 0,
            ),
            child: Text(l10n.timeBillButton),
          ),
        ],
      ),
    ).whenComplete(controller.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.timeTitle),
        actions: [
          IconButton(
            tooltip: l10n.timeAdd,
            icon: const Icon(Icons.more_time),
            onPressed: () => unawaited(_addManual()),
          ),
        ],
      ),
      body: StreamBuilder<BusinessProfile?>(
        stream: widget.profiles.watchProfile(),
        builder: (context, profileSnap) => StreamBuilder<List<TimeEntry>>(
          stream: widget.time.watchEntries(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return ErrorView(title: l10n.errorStorage);
            final all = snapshot.data;
            if (all == null) return const LoadingView();
            final profile = profileSnap.data;
            final running = all.where((e) => e.isRunning).firstOrNull;
            final open = all.where((e) => !e.isRunning && !e.isBilled);
            final billed = all.where((e) => e.isBilled).take(10).toList();
            final byClient = <String, List<TimeEntry>>{};
            for (final e in open) {
              byClient.putIfAbsent(e.clientId ?? '', () => []).add(e);
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: maxContentWidth),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    Space.md,
                    Space.sm,
                    Space.md,
                    Space.xxl,
                  ),
                  children: [
                    if (running != null)
                      _RunningCard(
                        entry: running,
                        onStop: () => unawaited(
                          _run<TimeEntry>(widget.time.stop(running.id)),
                        ),
                      )
                    else
                      _StartCard(
                        client: _client,
                        noteController: _noteController,
                        onNote: (v) => _note = v,
                        onPickClient: () async {
                          final picked = await showClientPicker(
                            context,
                            widget.clients,
                          );
                          if (picked != null) setState(() => _client = picked);
                        },
                        onClearClient: () => setState(() => _client = null),
                        onStart: () => unawaited(_start()),
                      ),
                    if (all.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: Space.xl),
                        child: EmptyView(
                          icon: Icons.timer_outlined,
                          title: l10n.timeEmptyTitle,
                          message: l10n.timeEmptyMessage,
                        ),
                      ),
                    if (byClient.isNotEmpty) ...[
                      _Heading(l10n.timeToBill),
                      for (final group in byClient.values)
                        _ClientGroup(
                          entries: group,
                          onBill: () => unawaited(_bill(group, profile)),
                          onDelete: (e) async {
                            final yes = await confirm(
                              context,
                              title: l10n.timeDeleteTitle,
                              confirmLabel: l10n.actionDelete,
                              cancelLabel: l10n.actionCancel,
                              isDestructive: true,
                            );
                            if (yes) {
                              await _run<void>(widget.time.deleteEntry(e.id));
                            }
                          },
                        ),
                    ],
                    if (billed.isNotEmpty) ...[
                      _Heading(l10n.timeBilled),
                      Card(
                        clipBehavior: Clip.antiAlias,
                        shape: const RoundedRectangleBorder(
                          borderRadius: Corners.lgBorder,
                        ),
                        child: Column(
                          children: [
                            for (final e in billed)
                              _EntryTile(
                                entry: e,
                                showClient: true,
                                leading: Icon(
                                  Icons.check_circle_outline,
                                  color: context.colors.primary,
                                ),
                                onTap: () => unawaited(
                                  context.push(
                                    InvoicingRoutes.view(e.invoiceId!),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// "3.5 h": hours with up to two decimals.
String _hours(BuildContext context, int hoursMilli) =>
    context.l10n.timeTotalHours(Amounts.quantity(hoursMilli));

class _Heading extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(Space.xs, Space.lg, Space.xs, Space.sm),
    child: Text(text, style: context.text.titleSmall),
  );
}

class _StartCard extends StatelessWidget {
  const new({
    required this.client,
    required this.noteController,
    required this.onNote,
    required this.onPickClient,
    required this.onClearClient,
    required this.onStart,
  });

  final Client? client;
  final TextEditingController noteController;
  final ValueChanged<String> onNote;
  final VoidCallback onPickClient;
  final VoidCallback onClearClient;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final chosen = client;
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLow,
        borderRadius: Corners.lgBorder,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: InputChip(
              avatar: const Icon(Icons.person_outline),
              label: Text(chosen?.name ?? l10n.timeClient),
              onPressed: onPickClient,
              onDeleted: chosen == null ? null : onClearClient,
            ),
          ),
          Space.gapSm,
          TextField(
            controller: noteController,
            onChanged: onNote,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(hintText: l10n.timeWorkingOn),
          ),
          Space.gapMd,
          AppButton(
            label: l10n.timeStart,
            icon: Icons.play_arrow_rounded,
            expand: true,
            onPressed: onStart,
          ),
        ],
      ),
    );
  }
}

/// The running timer, ticking every second.
class _RunningCard extends StatefulWidget {
  const new({required this.entry, required this.onStop});

  final TimeEntry entry;
  final VoidCallback onStop;

  @override
  State<_RunningCard> createState() => _RunningCardState();
}

class _RunningCardState extends State<_RunningCard> {
  late final Timer _ticker = Timer.periodic(
    const Duration(seconds: 1),
    (_) => setState(() {}),
  );

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final e = widget.entry;
    final elapsed = e.elapsed(DateTime.now().toUtc());
    String two(int n) => n.toString().padLeft(2, '0');
    final clock =
        '${elapsed.inHours}:${two(elapsed.inMinutes % 60)}:'
        '${two(elapsed.inSeconds % 60)}';
    final ink = context.colors.onPrimaryContainer;
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: Corners.lgBorder,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clock,
                  style: context.text.displaySmall?.copyWith(
                    color: ink,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  [
                    if (e.clientName.isNotEmpty) e.clientName,
                    if (e.note.isNotEmpty) e.note,
                  ].join(' · '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.text.bodyMedium?.copyWith(color: ink),
                ),
              ],
            ),
          ),
          Space.gapMd,
          FilledButton.icon(
            onPressed: widget.onStop,
            icon: const Icon(Icons.stop_rounded),
            label: Text(l10n.timeStop),
          ),
        ],
      ),
    );
  }
}

class _ClientGroup extends StatelessWidget {
  const new({
    required this.entries,
    required this.onBill,
    required this.onDelete,
  });

  final List<TimeEntry> entries;
  final VoidCallback onBill;
  final ValueChanged<TimeEntry> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now().toUtc();
    final total = entries.fold(0, (sum, e) => sum + e.hoursMilli(now));
    final name = entries.first.clientName;
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(borderRadius: Corners.lgBorder),
      child: Column(
        children: [
          ListTile(
            title: Text(
              name.isEmpty ? l10n.timeNoClient : name,
              style: context.text.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(_hours(context, total)),
            trailing: FilledButton.tonal(
              onPressed: onBill,
              child: Text(l10n.timeBillButton),
            ),
          ),
          const Divider(height: 1),
          for (final e in entries)
            _EntryTile(entry: e, onLongPress: () => onDelete(e)),
        ],
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  const new({
    required this.entry,
    this.showClient = false,
    this.leading,
    this.onTap,
    this.onLongPress,
  });

  final TimeEntry entry;
  final bool showClient;
  final Widget? leading;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final start = entry.startedAt.toLocal();
    final end = entry.endedAt?.toLocal();
    final times = DateFormat.Hm();
    return ListTile(
      leading: leading,
      title: Text(
        [
          if (showClient && entry.clientName.isNotEmpty) entry.clientName,
          if (entry.note.isNotEmpty) entry.note,
        ].join(' · ').ifEmpty(DateFormat.yMMMEd().format(start)),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${DateFormat.MMMd().format(start)} · ${times.format(start)}'
        '${end == null ? '' : '–${times.format(end)}'}',
      ),
      trailing: Text(
        _hours(context, entry.hoursMilli(DateTime.now().toUtc())),
        style: context.text.titleSmall?.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      onTap: onTap,
      onLongPress: onLongPress,
    );
  }
}

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}

/// What the "Add time" sheet returns.
class _ManualTime {
  const new({
    required this.day,
    required this.minutes,
    required this.note,
    this.client,
  });

  final DateTime day;
  final int minutes;
  final String note;
  final Client? client;
}

class _ManualTimeSheet extends StatefulWidget {
  const new({required this.clients});

  final ClientRepository clients;

  @override
  State<_ManualTimeSheet> createState() => _ManualTimeSheetState();
}

class _ManualTimeSheetState extends State<_ManualTimeSheet> {
  DateTime _day = DateTime.now();
  int _hoursMilli = 0;
  String _note = '';
  Client? _client;
  bool _showError = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Space.md,
        0,
        Space.md,
        MediaQuery.viewInsetsOf(context).bottom + Space.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.timeAddTitle, style: context.text.titleLarge),
          Space.gapMd,
          FieldGroup(
            children: [
              GroupTextField(
                label: l10n.timeHours,
                initial: '',
                suffix: l10n.timeUnit,
                autofocus: true,
                errorText: _showError && _hoursMilli <= 0
                    ? l10n.timeHoursInvalid
                    : null,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => setState(
                  () => _hoursMilli = Amounts.parse(v, decimals: 3) ?? 0,
                ),
              ),
              GroupTile(
                label: l10n.expenseDate,
                value: DateFormat.yMMMd().format(_day),
                trailing: const Icon(Icons.calendar_today_outlined),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _day,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (picked != null) setState(() => _day = picked);
                },
              ),
              GroupTile(
                label: l10n.timeClient,
                value: _client?.name ?? l10n.timeNoClient,
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final picked = await showClientPicker(
                    context,
                    widget.clients,
                  );
                  if (picked != null) setState(() => _client = picked);
                },
              ),
              GroupTextField(
                label: l10n.timeWorkingOn,
                initial: '',
                textCapitalization: TextCapitalization.sentences,
                onChanged: (v) => _note = v,
              ),
            ],
          ),
          Space.gapMd,
          AppButton(
            label: l10n.actionSave,
            expand: true,
            onPressed: () {
              if (_hoursMilli <= 0) {
                setState(() => _showError = true);
                return;
              }
              Navigator.pop(
                context,
                _ManualTime(
                  day: _day,
                  minutes: (_hoursMilli * 60 + 500) ~/ 1000,
                  note: _note.trim(),
                  client: _client,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
