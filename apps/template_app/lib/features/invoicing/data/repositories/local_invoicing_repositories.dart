import 'dart:typed_data';

import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/payment.dart';
import '../../domain/entities/saved_item.dart';
import '../../domain/entities/time_entry.dart';
import '../../domain/repositories/invoicing_repositories.dart';
import '../local/invoicing_local_source.dart';

/// Database errors become a [StorageFailure], never a raw exception.
Future<Result<T>> _storage<T>(Future<T> Function() action) => guard(
  action,
  onError: (error, stackTrace) =>
      StorageFailure(cause: error, stackTrace: stackTrace),
);

/// Offline: the profile lives in the device database.
class LocalBusinessProfileRepository implements BusinessProfileRepository {
  new({required this._local, required this._clock});

  final InvoicingLocalSource _local;
  final Clock _clock;

  @override
  Stream<BusinessProfile?> watchProfile() => _local.watchProfile();

  @override
  Future<Result<BusinessProfile?>> getProfile() => _storage(_local.findProfile);

  @override
  Future<Result<BusinessProfile>> saveProfile(BusinessProfile profile) async {
    if (profile.validate() case final failure?) return Result.err(failure);
    final clean = profile.copyWith(
      name: profile.name.trim(),
      vatNumber: profile.vatNumber.trim(),
    );
    return await _storage(() async {
      await _local.upsertProfile(clean, _clock.nowUtc());
      return clean;
    });
  }
}

class LocalClientRepository implements ClientRepository {
  new({required this._local, required this._ids, required this._clock});

  final InvoicingLocalSource _local;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Stream<List<Client>> watchClients({String query = ''}) =>
      _local.watchClients(query: query);

  @override
  Future<Result<Client>> getClient(String id) async {
    final found = await _storage(() => _local.findClient(id));
    return switch (found) {
      Ok(value: final client?) => Result.ok(client),
      Ok() => const Result.err(NotFoundFailure()),
      Err(:final failure) => Result.err(failure),
    };
  }

  @override
  Future<Result<Client>> saveClient(ClientDraft draft) async {
    if (draft.validate() case final failure?) return Result.err(failure);
    return await _storage(() async {
      final now = _clock.nowUtc();
      final id = draft.id ?? _ids.newId();
      final client = Client(
        id: id,
        name: draft.name.trim(),
        email: draft.email.trim(),
        phone: draft.phone.trim(),
        address: draft.address.trim(),
        vatNumber: draft.vatNumber.trim(),
      );
      final createdAt = draft.isNew ? now : await _local.clientCreatedAt(id);
      await _local.upsertClient(
        client,
        createdAt: createdAt ?? now,
        updatedAt: now,
      );
      return client;
    });
  }

  @override
  Future<Result<void>> deleteClient(String id) =>
      _storage(() => _local.markClientDeleted(id, _clock.nowUtc()));
}

class LocalSavedItemRepository implements SavedItemRepository {
  new({required this._local, required this._ids, required this._clock});

  final InvoicingLocalSource _local;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Stream<List<SavedItem>> watchItems({String query = ''}) =>
      _local.watchItems(query: query);

  @override
  Future<Result<SavedItem>> saveItem(SavedItemDraft draft) async {
    if (draft.validate() case final failure?) return Result.err(failure);
    return await _storage(() async {
      final now = _clock.nowUtc();
      final id = draft.id ?? _ids.newId();
      final item = SavedItem(
        id: id,
        description: draft.description.trim(),
        unitPriceMinor: draft.unitPriceMinor,
        unit: draft.unit.trim(),
      );
      final createdAt =
          (draft.id == null ? null : await _local.itemCreatedAt(id)) ?? now;
      await _local.upsertItem(item, createdAt: createdAt, updatedAt: now);
      return item;
    });
  }

  @override
  Future<Result<void>> deleteItem(String id) =>
      _storage(() => _local.markItemDeleted(id, _clock.nowUtc()));
}

class LocalExpenseRepository implements ExpenseRepository {
  new({required this._local, required this._ids, required this._clock});

  final InvoicingLocalSource _local;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Stream<List<Expense>> watchExpenses() => _local.watchExpenses();

  @override
  Future<Result<Expense>> getExpense(String id) async {
    final found = await _storage(() => _local.findExpense(id));
    return switch (found) {
      Ok(value: final expense?) => Result.ok(expense),
      Ok() => const Result.err(NotFoundFailure()),
      Err(:final failure) => Result.err(failure),
    };
  }

  @override
  Future<Result<Expense>> saveExpense(ExpenseDraft draft) async {
    if (draft.validate() case final failure?) return Result.err(failure);
    return await _storage(() async {
      final now = _clock.nowUtc();
      final existing = draft.id == null
          ? null
          : await _local.findExpense(draft.id!);
      final day = draft.spentOn;
      final expense = Expense(
        id: draft.id ?? _ids.newId(),
        spentOn: DateTime.utc(day.year, day.month, day.day),
        category: draft.category,
        amountMinor: draft.amountMinor,
        vatMinor: draft.vatMinor,
        currencyCode: draft.currencyCode,
        supplier: draft.supplier.trim(),
        description: draft.description.trim(),
        receiptJpg: draft.receiptJpg,
        distanceMilli: draft.isTrip ? draft.distanceMilli : 0,
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );
      await _local.upsertExpense(expense);
      return expense;
    });
  }

  @override
  Future<Result<void>> deleteExpense(String id) =>
      _storage(() => _local.markExpenseDeleted(id, _clock.nowUtc()));
}

class LocalTimeEntryRepository implements TimeEntryRepository {
  new({required this._local, required this._ids, required this._clock});

  static const endBeforeStart = 'end_before_start';

  final InvoicingLocalSource _local;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Stream<List<TimeEntry>> watchEntries() => _local.watchTimeEntries();

  @override
  Future<Result<TimeEntry>> start({Client? client, String note = ''}) =>
      _storage(() async {
        final now = _clock.nowUtc();
        for (final running in await _local.runningTimeEntries()) {
          await _local.upsertTimeEntry(_ended(running, now));
        }
        final entry = TimeEntry(
          id: _ids.newId(),
          startedAt: now,
          clientId: client?.id,
          clientName: client?.name ?? '',
          note: note.trim(),
          createdAt: now,
          updatedAt: now,
        );
        await _local.upsertTimeEntry(entry);
        return entry;
      });

  @override
  Future<Result<TimeEntry>> stop(String id) async {
    final found = await _storage(() => _local.findTimeEntry(id));
    switch (found) {
      case Ok(value: final entry?) when entry.isRunning:
        return await _storage(() async {
          final stopped = _ended(entry, _clock.nowUtc());
          await _local.upsertTimeEntry(stopped);
          return stopped;
        });
      case Ok(value: final entry?):
        return Result.ok(entry);
      case Ok():
        return const Result.err(NotFoundFailure());
      case Err(:final failure):
        return Result.err(failure);
    }
  }

  @override
  Future<Result<TimeEntry>> addEntry({
    required DateTime startedAt,
    required DateTime endedAt,
    Client? client,
    String note = '',
  }) async {
    if (!endedAt.isAfter(startedAt)) {
      return const Result.err(
        ValidationFailure(fieldErrors: {'duration': endBeforeStart}),
      );
    }
    return await _storage(() async {
      final now = _clock.nowUtc();
      final entry = TimeEntry(
        id: _ids.newId(),
        startedAt: startedAt.toUtc(),
        endedAt: endedAt.toUtc(),
        clientId: client?.id,
        clientName: client?.name ?? '',
        note: note.trim(),
        createdAt: now,
        updatedAt: now,
      );
      await _local.upsertTimeEntry(entry);
      return entry;
    });
  }

  @override
  Future<Result<void>> deleteEntry(String id) =>
      _storage(() => _local.markTimeEntryDeleted(id, _clock.nowUtc()));

  @override
  Future<Result<void>> markBilled(List<String> ids, String invoiceId) =>
      _storage(
        () => _local.markTimeEntriesBilled(ids, invoiceId, _clock.nowUtc()),
      );

  TimeEntry _ended(TimeEntry e, DateTime at) => TimeEntry(
    id: e.id,
    startedAt: e.startedAt,
    endedAt: at,
    clientId: e.clientId,
    clientName: e.clientName,
    note: e.note,
    invoiceId: e.invoiceId,
    createdAt: e.createdAt,
    updatedAt: at,
  );
}

class LocalDocumentRepository implements DocumentRepository {
  new({
    required this._local,
    required this._profiles,
    required this._ids,
    required this._clock,
  });

  final InvoicingLocalSource _local;
  final BusinessProfileRepository _profiles;
  final IdGenerator _ids;
  final Clock _clock;

  @override
  Stream<List<Document>> watchDocuments({DocumentKind? kind}) =>
      _local.watchDocuments(kind: kind);

  @override
  Future<Result<Document>> getDocument(String id) async {
    final found = await _storage(() => _local.findDocument(id));
    return switch (found) {
      Ok(value: final document?) => Result.ok(document),
      Ok() => const Result.err(NotFoundFailure()),
      Err(:final failure) => Result.err(failure),
    };
  }

  @override
  Future<Result<Document>> saveDocument(DocumentDraft draft) async {
    if (draft.validate() case final failure?) return Result.err(failure);

    final profile = await _profiles.getProfile();
    final currency = profile.valueOrNull?.currencyCode;
    if (currency == null) {
      return Result.err(profile.failureOrNull ?? const NotFoundFailure());
    }

    final existing = draft.isNew ? null : await _local.findDocument(draft.id!);
    if (!draft.isNew && existing == null) {
      return const Result.err(NotFoundFailure());
    }
    if (existing != null && existing.status != DocumentStatus.draft) {
      return const Result.err(ConflictFailure());
    }

    final client = await _local.findClient(draft.clientId!);
    if (client == null) {
      return const Result.err(
        ValidationFailure(
          fieldErrors: {'client': DocumentDraft.clientRequired},
        ),
      );
    }

    return await _storage(
      () => _local.transaction(() async {
        final now = _clock.nowUtc();
        final number =
            existing?.number ??
            formatDocumentNumber(
              profile.valueOrNull!.prefixFor(draft.kind),
              draft.issueDate.year,
              await _local.nextSequence(draft.kind, draft.issueDate.year),
            );
        final document = Document(
          id: existing?.id ?? _ids.newId(),
          kind: draft.kind,
          number: number,
          status: DocumentStatus.draft,
          issueDate: draft.issueDate,
          dueDate: draft.dueDate,
          currencyCode: existing?.currencyCode ?? currency,
          lines: [
            for (final line in draft.lines)
              line.copyWith(description: line.description.trim()),
          ],
          clientId: client.id,
          clientName: client.name,
          clientAddress: client.address,
          clientVatNumber: client.vatNumber,
          notes: draft.notes.trim(),
          depositPercent: draft.depositPercent,
          discountBasisPoints: draft.discountBasisPoints,
          withholdingBasisPoints: draft.withholdingBasisPoints,
          pricesIncludeTax: draft.pricesIncludeTax,
          sourceEstimateId: draft.sourceEstimateId,
          reference: draft.reference.trim(),
          createdAt: existing?.createdAt ?? now,
          updatedAt: now,
        );
        await _local.upsertDocument(document);
        return document;
      }),
    );
  }

  @override
  Future<Result<Document>> setStatus(String id, DocumentStatus status) async {
    final found = await getDocument(id);
    return await found.andThen((document) async {
      final allowed = switch (status) {
        DocumentStatus.accepted => document.isEstimate,
        DocumentStatus.paid => document.isInvoice,
        DocumentStatus.draft => false,
        // An issued credit note is final, like an invoice is.
        DocumentStatus.voided => !document.isCreditNote,
        DocumentStatus.sent =>
          !document.isCreditNote || document.status == DocumentStatus.draft,
      };
      if (!allowed) return const Result.err(ConflictFailure());
      if (document.isCreditNote) return await _issueCreditNote(document);
      if (status == DocumentStatus.paid) {
        if (document.status == DocumentStatus.paid) return Result.ok(document);
        return await recordPayment(
          id,
          amountMinor: document.balanceMinor,
          receivedOn: _today(),
          allowZero: true,
        );
      }
      final reopened =
          status == DocumentStatus.sent &&
          document.status == DocumentStatus.paid;
      final updated = document.copyWith(
        status: status,
        updatedAt: _clock.nowUtc(),
        clearPaidAt: true,
        payments: reopened ? const [] : null,
      );
      return await _storage(() async {
        await _local.upsertDocument(updated);
        return updated;
      });
    });
  }

  @override
  Future<Result<Document>> acceptWithSignature(
    String estimateId, {
    required Uint8List signaturePng,
    required String signedBy,
  }) async {
    final found = await getDocument(estimateId);
    return await found.andThen((estimate) async {
      final open =
          estimate.status == DocumentStatus.draft ||
          estimate.status == DocumentStatus.sent;
      if (!estimate.isEstimate || !open || signaturePng.isEmpty) {
        return const Result.err(ConflictFailure());
      }
      final now = _clock.nowUtc();
      final updated = estimate.copyWith(
        status: DocumentStatus.accepted,
        acceptedSignaturePng: signaturePng,
        acceptedBy: signedBy.trim(),
        acceptedAt: now,
        updatedAt: now,
      );
      return await _storage(() async {
        await _local.upsertDocument(updated);
        return updated;
      });
    });
  }

  @override
  Future<Result<Document>> recordPayment(
    String invoiceId, {
    required int amountMinor,
    required DateTime receivedOn,
    PaymentMethod method = PaymentMethod.bankTransfer,
    String note = '',
    bool allowZero = false,
  }) async {
    final found = await getDocument(invoiceId);
    return await found.andThen((document) async {
      if (!document.isInvoice ||
          document.status == DocumentStatus.voided ||
          document.status == DocumentStatus.paid) {
        return const Result.err(ConflictFailure());
      }
      if (amountMinor < 0 || (amountMinor == 0 && !allowZero)) {
        return const Result.err(
          ValidationFailure(fieldErrors: {'amount': Payment.amountRequired}),
        );
      }
      final payments = [
        ...document.payments,
        if (amountMinor > 0)
          Payment(
            id: _ids.newId(),
            amountMinor: amountMinor,
            receivedOn: receivedOn,
            method: method,
            note: note.trim(),
          ),
      ];
      return await _save(document, payments);
    });
  }

  @override
  Future<Result<Document>> removePayment(
    String invoiceId,
    String paymentId,
  ) async {
    final found = await getDocument(invoiceId);
    return await found.andThen(
      (document) async => await _save(document, [
        for (final p in document.payments)
          if (p.id != paymentId) p,
      ]),
    );
  }

  /// Stores [payments] and settles the status.
  Future<Result<Document>> _save(
    Document document,
    List<Payment> payments,
  ) async {
    final updated = _settled(document, payments);
    return await _storage(() async {
      await _local.upsertDocument(updated);
      return updated;
    });
  }

  /// [document] with [payments]: paid in full means paid, dated by the
  /// last payment; anything less is still sent.
  Document _settled(Document document, List<Payment> payments) {
    final withPayments = document.copyWith(payments: payments);
    final settled = withPayments.balanceMinor == 0;
    final last = payments.isEmpty
        ? null
        : payments
              .map((p) => p.receivedOn)
              .reduce((a, b) => a.isAfter(b) ? a : b);
    return withPayments.copyWith(
      status: settled ? DocumentStatus.paid : DocumentStatus.sent,
      paidAt: settled ? last ?? _today() : null,
      clearPaidAt: !settled,
      updatedAt: _clock.nowUtc(),
    );
  }

  @override
  Future<Result<Document>> convertToInvoice(String estimateId) async {
    final found = await getDocument(estimateId);
    return await found.andThen((estimate) async {
      if (estimate.isInvoice || estimate.clientId == null) {
        return const Result.err(ConflictFailure());
      }
      final profile = (await _profiles.getProfile()).valueOrNull;
      final today = _today();
      final invoice = await saveDocument(
        DocumentDraft(
          kind: DocumentKind.invoice,
          clientId: estimate.clientId,
          issueDate: today,
          dueDate: today.add(Duration(days: profile?.paymentTermsDays ?? 14)),
          lines: estimate.lines,
          notes: estimate.notes,
          depositPercent: estimate.depositPercent,
          discountBasisPoints: estimate.discountBasisPoints,
          withholdingBasisPoints: estimate.withholdingBasisPoints,
          pricesIncludeTax: estimate.pricesIncludeTax,
          sourceEstimateId: estimate.id,
        ),
      );
      if (invoice.isOk && estimate.status != DocumentStatus.accepted) {
        await setStatus(estimate.id, DocumentStatus.accepted);
      }
      return invoice;
    });
  }

  @override
  Future<Result<Document>> duplicate(String id) async {
    final found = await getDocument(id);
    return await found.andThen((source) async {
      final profile = (await _profiles.getProfile()).valueOrNull;
      final today = _today();
      final days = source.isInvoice
          ? profile?.paymentTermsDays ?? 14
          : profile?.estimateValidDays ?? 30;
      return await saveDocument(
        DocumentDraft(
          kind: source.kind,
          clientId: source.clientId,
          issueDate: today,
          dueDate: today.add(Duration(days: days)),
          lines: source.lines,
          notes: source.notes,
          depositPercent: source.depositPercent,
          discountBasisPoints: source.discountBasisPoints,
          withholdingBasisPoints: source.withholdingBasisPoints,
          pricesIncludeTax: source.pricesIncludeTax,
        ),
      );
    });
  }

  @override
  Future<Result<Document>> setRepeat(
    String invoiceId,
    int months, {
    required DateTime today,
  }) async {
    final found = await getDocument(invoiceId);
    return await found.andThen((invoice) async {
      final issued =
          invoice.status == DocumentStatus.sent ||
          invoice.status == DocumentStatus.paid;
      if (!invoice.isInvoice || !issued || months < 0) {
        return const Result.err(ConflictFailure());
      }
      DateTime? next;
      if (months > 0) {
        var step = 1;
        next = addMonths(invoice.issueDate, months);
        while (!next!.isAfter(today)) {
          next = addMonths(invoice.issueDate, months * ++step);
        }
      }
      final updated = invoice.copyWith(
        repeatMonths: months,
        nextRepeatOn: next,
        clearNextRepeat: next == null,
        updatedAt: _clock.nowUtc(),
      );
      return await _storage(() async {
        await _local.upsertDocument(updated);
        return updated;
      });
    });
  }

  @override
  Future<Result<int>> createDueRepeats(DateTime today) async {
    final all = await _storage(() => _local.watchDocuments().first);
    return await all.andThen((documents) async {
      final profile = (await _profiles.getProfile()).valueOrNull;
      final terms = profile?.paymentTermsDays ?? 14;
      var made = 0;
      for (final source in documents) {
        if (!source.repeats || source.status == DocumentStatus.voided) {
          continue;
        }
        var next = source.nextRepeatOn!;
        // A long time away from the app makes at most a year of copies.
        var guard = 0;
        while (!next.isAfter(today) && guard++ < 12) {
          final copy = await saveDocument(
            DocumentDraft(
              kind: DocumentKind.invoice,
              clientId: source.clientId,
              issueDate: next,
              dueDate: next.add(Duration(days: terms)),
              lines: source.lines,
              notes: source.notes,
              discountBasisPoints: source.discountBasisPoints,
              withholdingBasisPoints: source.withholdingBasisPoints,
              pricesIncludeTax: source.pricesIncludeTax,
            ),
          );
          // E.g. the client was deleted: leave this one for the user.
          if (copy.isErr) break;
          made++;
          next = _following(source, next);
        }
        if (next != source.nextRepeatOn) {
          final moved = source.copyWith(
            nextRepeatOn: next,
            updatedAt: _clock.nowUtc(),
          );
          final saved = await _storage(() => _local.upsertDocument(moved));
          if (saved.isErr) return Result.err(saved.failureOrNull!);
        }
      }
      return Result.ok(made);
    });
  }

  /// The repeat after [current], counted from the issue date so that
  /// month ends stay month ends (31 Jan → 28 Feb → 31 Mar).
  DateTime _following(Document source, DateTime current) {
    var step = 1;
    var next = addMonths(source.issueDate, source.repeatMonths);
    while (!next.isAfter(current)) {
      next = addMonths(source.issueDate, source.repeatMonths * ++step);
    }
    return next;
  }

  @override
  Future<Result<Document>> createCreditNote(String invoiceId) async {
    final found = await getDocument(invoiceId);
    return await found.andThen((invoice) async {
      final issued =
          invoice.status == DocumentStatus.sent ||
          invoice.status == DocumentStatus.paid;
      if (!invoice.isInvoice || !issued || invoice.clientId == null) {
        return const Result.err(ConflictFailure());
      }
      final today = _today();
      return await saveDocument(
        DocumentDraft(
          kind: DocumentKind.creditNote,
          clientId: invoice.clientId,
          issueDate: today,
          dueDate: today,
          lines: invoice.lines,
          discountBasisPoints: invoice.discountBasisPoints,
          withholdingBasisPoints: invoice.withholdingBasisPoints,
          pricesIncludeTax: invoice.pricesIncludeTax,
          sourceEstimateId: invoice.id,
          reference: invoice.number,
        ),
      );
    });
  }

  /// Issues a draft credit note and takes its amount off the invoice it
  /// corrects (up to what is still owed there).
  Future<Result<Document>> _issueCreditNote(Document note) async {
    final now = _clock.nowUtc();
    final issued = note.copyWith(status: DocumentStatus.sent, updatedAt: now);
    final source = note.sourceEstimateId == null
        ? null
        : await _local.findDocument(note.sourceEstimateId!);
    return await _storage(
      () => _local.transaction(() async {
        await _local.upsertDocument(issued);
        if (source != null && source.isInvoice) {
          final amount = note.totals.totalMinor < source.balanceMinor
              ? note.totals.totalMinor
              : source.balanceMinor;
          if (amount > 0 && source.status == DocumentStatus.sent) {
            await _local.upsertDocument(
              _settled(source, [
                ...source.payments,
                Payment(
                  id: note.id,
                  amountMinor: amount,
                  receivedOn: note.issueDate,
                  method: PaymentMethod.creditNote,
                  note: note.number,
                ),
              ]),
            );
          }
        }
        return issued;
      }),
    );
  }

  @override
  Future<Result<int>> setNextNumber(DocumentKind kind, int next) async {
    final year = _today().year;
    final last = await _storage(() => _local.lastSequence(kind, year));
    return await last.andThen((used) async {
      if (next <= used) {
        return const Result.err(
          ValidationFailure(
            fieldErrors: {'nextNumber': DocumentDraft.numberAlreadyUsed},
          ),
        );
      }
      return await _storage(() async {
        await _local.setLastSequence(kind, year, next - 1);
        return next;
      });
    });
  }

  @override
  Future<Result<int>> nextNumber(DocumentKind kind) async {
    final year = _today().year;
    return await _storage(
      () async => await _local.lastSequence(kind, year) + 1,
    );
  }

  @override
  Future<Result<void>> deleteDocument(String id) async {
    final found = await getDocument(id);
    return await found.andThen((document) async {
      if (document.status != DocumentStatus.draft) {
        if (document.isCreditNote) return const Result.err(ConflictFailure());
        return (await setStatus(id, DocumentStatus.voided)).map((_) {});
      }
      if (document.isInvoice) {
        return (await setStatus(id, DocumentStatus.voided)).map((_) {});
      }
      return await _storage(
        () => _local.markDocumentDeleted(id, _clock.nowUtc()),
      );
    });
  }

  /// The user's calendar date, stored as UTC midnight.
  DateTime _today() {
    final now = _clock.nowUtc().toLocal();
    return DateTime.utc(now.year, now.month, now.day);
  }
}

/// [date] moved by [months] calendar months, keeping the day of the month
/// or using the month's last day when it is shorter.
DateTime addMonths(DateTime date, int months) {
  final first = DateTime.utc(date.year, date.month + months);
  final lastDay = DateTime.utc(first.year, first.month + 1, 0).day;
  return DateTime.utc(
    first.year,
    first.month,
    date.day > lastDay ? lastDay : date.day,
  );
}
