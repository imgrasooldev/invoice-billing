import 'dart:typed_data';

import 'package:kit_core/kit_core.dart';

import '../entities/business_profile.dart';
import '../entities/client.dart';
import '../entities/document.dart';
import '../entities/expense.dart';
import '../entities/payment.dart';
import '../entities/saved_item.dart';
import '../entities/time_entry.dart';

/// The user's own business details. There is exactly one profile, or none
/// before setup.
abstract interface class BusinessProfileRepository {
  /// Emits `null` until setup is done, then every saved version.
  Stream<BusinessProfile?> watchProfile();

  Future<Result<BusinessProfile?>> getProfile();

  Future<Result<BusinessProfile>> saveProfile(BusinessProfile profile);
}

abstract interface class ClientRepository {
  /// Live list, A–Z, optionally filtered by name, email or phone.
  Stream<List<Client>> watchClients({String query = ''});

  Future<Result<Client>> getClient(String id);

  /// Creates the client when `draft.id` is null, otherwise updates it.
  Future<Result<Client>> saveClient(ClientDraft draft);

  /// Past documents keep their copy of the client's details.
  Future<Result<void>> deleteClient(String id);
}

/// Money the business spent, with receipt photos. Offline only.
abstract interface class ExpenseRepository {
  /// Live list, newest first.
  Stream<List<Expense>> watchExpenses();

  Future<Result<Expense>> getExpense(String id);

  /// Creates the expense when `draft.id` is null, otherwise updates it.
  Future<Result<Expense>> saveExpense(ExpenseDraft draft);

  Future<Result<void>> deleteExpense(String id);
}

/// Time worked, from the timer or typed in. Offline only.
abstract interface class TimeEntryRepository {
  /// Live list, newest first; a running timer is first.
  Stream<List<TimeEntry>> watchEntries();

  /// Starts the timer, for [client] when given. A timer already running
  /// is stopped first: there is only ever one.
  Future<Result<TimeEntry>> start({Client? client, String note = ''});

  Future<Result<TimeEntry>> stop(String id);

  /// Time worked without the timer. Fails with [ValidationFailure] when
  /// [endedAt] is not after [startedAt].
  Future<Result<TimeEntry>> addEntry({
    required DateTime startedAt,
    required DateTime endedAt,
    Client? client,
    String note = '',
  });

  Future<Result<void>> deleteEntry(String id);

  /// Marks [ids] as charged on [invoiceId].
  Future<Result<void>> markBilled(List<String> ids, String invoiceId);
}

/// The business's own price list.
abstract interface class SavedItemRepository {
  /// Live list, A–Z, optionally filtered by description.
  Stream<List<SavedItem>> watchItems({String query = ''});

  /// Creates the item when `draft.id` is null, otherwise updates it.
  Future<Result<SavedItem>> saveItem(SavedItemDraft draft);

  Future<Result<void>> deleteItem(String id);
}

abstract interface class DocumentRepository {
  /// Live list, newest first. [kind] null means both kinds.
  Stream<List<Document>> watchDocuments({DocumentKind? kind});

  Future<Result<Document>> getDocument(String id);

  /// Creates (giving the next number) or updates a draft. Only drafts can
  /// be changed: an issued document fails with [ConflictFailure].
  Future<Result<Document>> saveDocument(DocumentDraft draft);

  /// Marking an invoice paid records a payment for what is left.
  /// Marking it sent again removes its payments.
  Future<Result<Document>> setStatus(String id, DocumentStatus status);

  /// Adds money received to a sent invoice; it becomes paid once nothing
  /// is left. Fails with [ValidationFailure] for a zero amount.
  Future<Result<Document>> recordPayment(
    String invoiceId, {
    required int amountMinor,
    required DateTime receivedOn,
    PaymentMethod method = PaymentMethod.bankTransfer,
    String note = '',
  });

  /// Takes a payment back off (entered by mistake).
  Future<Result<Document>> removePayment(String invoiceId, String paymentId);

  /// The client accepted an estimate by signing on this phone: stores the
  /// signature and their name, and the estimate becomes accepted. Fails
  /// with [ConflictFailure] for anything but a draft or sent estimate.
  Future<Result<Document>> acceptWithSignature(
    String estimateId, {
    required Uint8List signaturePng,
    required String signedBy,
  });

  /// A new draft invoice with the estimate's client and lines; the estimate
  /// becomes accepted.
  Future<Result<Document>> convertToInvoice(String estimateId);

  /// A new draft with the same client, lines and terms, dated today.
  Future<Result<Document>> duplicate(String id);

  /// Repeats a sent or paid invoice every [months] months (0 stops it).
  /// The first copy is due one period after its issue date, or later if
  /// that day has already passed.
  Future<Result<Document>> setRepeat(
    String invoiceId,
    int months, {
    required DateTime today,
  });

  /// Makes the draft copies of repeating invoices that are due by [today]
  /// and returns how many were made.
  Future<Result<int>> createDueRepeats(DateTime today);

  /// A draft credit note for an issued invoice, with its lines; edit it
  /// for a partial credit. Issuing it (status sent) takes its amount off
  /// the invoice.
  Future<Result<Document>> createCreditNote(String invoiceId);

  /// The number the next document of [kind] gets this year.
  Future<Result<int>> nextNumber(DocumentKind kind);

  /// Makes the next document of [kind] this year number [next]. Numbers
  /// already used cannot be reused: fails with [ValidationFailure].
  Future<Result<int>> setNextNumber(DocumentKind kind, int next);

  /// Draft estimates and credit notes are deleted. Invoices are only ever voided, so their
  /// number sequence has no gaps (an EU VAT rule).
  Future<Result<void>> deleteDocument(String id);
}
