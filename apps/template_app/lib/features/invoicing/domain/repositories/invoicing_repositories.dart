import 'package:kit_core/kit_core.dart';

import '../entities/business_profile.dart';
import '../entities/client.dart';
import '../entities/document.dart';
import '../entities/saved_item.dart';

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

  Future<Result<Document>> setStatus(String id, DocumentStatus status);

  /// A new draft invoice with the estimate's client and lines; the estimate
  /// becomes accepted.
  Future<Result<Document>> convertToInvoice(String estimateId);

  /// A new draft with the same client, lines and terms, dated today.
  Future<Result<Document>> duplicate(String id);

  /// Draft estimates are deleted. Invoices are only ever voided, so their
  /// number sequence has no gaps (an EU VAT rule).
  Future<Result<void>> deleteDocument(String id);
}
