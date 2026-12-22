import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/line_item.dart';
import '../../domain/entities/trade.dart';
import '../../domain/repositories/invoicing_repositories.dart';

enum EditorStatus { loading, editing, saving, saved, failure }

class DocumentEditorState extends Equatable {
  const new({
    required this.draft,
    this.status = EditorStatus.loading,
    this.number,
    this.client,
    this.profile,
    this.savedId,
    this.fieldErrors = const {},
    this.failure,
  });

  final EditorStatus status;
  final DocumentDraft draft;

  /// Known once the document has been saved at least once.
  final String? number;
  final Client? client;
  final BusinessProfile? profile;

  /// Set when [status] is [EditorStatus.saved]: where to go next.
  final String? savedId;
  final Map<String, String> fieldErrors;
  final Failure? failure;

  String get currencyCode => profile?.currencyCode ?? 'EUR';
  List<CatalogItem> get catalog =>
      TradeCatalog.forTrade(profile?.trade ?? Trade.other);
  bool get isBusy =>
      status == EditorStatus.loading || status == EditorStatus.saving;

  DocumentEditorState copyWith({
    EditorStatus? status,
    DocumentDraft? draft,
    String? number,
    Client? client,
    BusinessProfile? profile,
    String? savedId,
    Map<String, String>? fieldErrors,
    Failure? failure,
  }) => DocumentEditorState(
    status: status ?? this.status,
    draft: draft ?? this.draft,
    number: number ?? this.number,
    client: client ?? this.client,
    profile: profile ?? this.profile,
    savedId: savedId ?? this.savedId,
    fieldErrors: fieldErrors ?? this.fieldErrors,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    status,
    draft,
    number,
    client,
    profile,
    savedId,
    fieldErrors,
    failure,
  ];
}

/// Create or edit one draft estimate or invoice.
class DocumentEditorCubit extends Cubit<DocumentEditorState> {
  new(this._documents, this._clients, this._profiles, this._clock)
    : super(
        DocumentEditorState(
          draft: DocumentDraft(
            kind: DocumentKind.estimate,
            issueDate: DateTime.utc(2000),
            dueDate: DateTime.utc(2000),
            lines: const [],
          ),
        ),
      );

  final DocumentRepository _documents;
  final ClientRepository _clients;
  final BusinessProfileRepository _profiles;
  final Clock _clock;

  /// A new document of [kind] when [documentId] is null, else that draft.
  Future<void> start({
    required DocumentKind kind,
    String? documentId,
    String? clientId,
  }) async {
    final profile = (await _profiles.getProfile()).valueOrNull;
    if (documentId == null) {
      final today = _today();
      final days = kind == DocumentKind.invoice
          ? profile?.paymentTermsDays ?? 14
          : profile?.estimateValidDays ?? 30;
      emit(
        state.copyWith(
          status: EditorStatus.editing,
          profile: profile,
          draft: DocumentDraft(
            kind: kind,
            issueDate: today,
            dueDate: today.add(Duration(days: days)),
            lines: const [],
            notes: switch (kind) {
              DocumentKind.invoice => profile?.invoiceNotes ?? '',
              DocumentKind.estimate => profile?.estimateNotes ?? '',
              DocumentKind.creditNote => '',
            },
            pricesIncludeTax:
                (profile?.vatRegistered ?? false) &&
                (profile?.pricesIncludeTax ?? false),
            withholdingBasisPoints: kind == DocumentKind.creditNote
                ? 0
                : profile?.withholdingBasisPoints ?? 0,
          ),
        ),
      );
      if (clientId != null) {
        final client = (await _clients.getClient(clientId)).valueOrNull;
        if (client != null) selectClient(client);
      }
      return;
    }

    final result = await _documents.getDocument(documentId);
    switch (result) {
      case Ok(value: final doc):
        final client = doc.clientId == null
            ? null
            : (await _clients.getClient(doc.clientId!)).valueOrNull;
        emit(
          state.copyWith(
            status: EditorStatus.editing,
            profile: profile,
            number: doc.number,
            client: client,
            draft: DocumentDraft(
              id: doc.id,
              kind: doc.kind,
              clientId: client?.id,
              issueDate: doc.issueDate,
              dueDate: doc.dueDate,
              lines: doc.lines,
              notes: doc.notes,
              depositPercent: doc.depositPercent,
              discountBasisPoints: doc.discountBasisPoints,
              withholdingBasisPoints: doc.withholdingBasisPoints,
              pricesIncludeTax: doc.pricesIncludeTax,
              sourceEstimateId: doc.sourceEstimateId,
              reference: doc.reference,
            ),
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(status: EditorStatus.failure, failure: failure));
    }
  }

  void selectClient(Client client) => emit(
    state.copyWith(
      client: client,
      draft: state.draft.copyWith(clientId: client.id),
      fieldErrors: Map.of(state.fieldErrors)..remove('client'),
    ),
  );

  /// A blank line, or one from the trade's price list. List prices are
  /// before VAT; on a document whose prices include VAT, VAT is added.
  LineItem newLine([CatalogItem? from]) {
    final rate = state.profile?.newLineTaxRate ?? 0;
    final price = from?.unitPriceMinor ?? 0;
    return LineItem(
      description: from?.description ?? '',
      quantityMilli: from?.quantityMilli ?? 1000,
      unitPriceMinor: state.draft.pricesIncludeTax
          ? roundDiv(price * (10000 + rate), 10000)
          : price,
      unit: from?.unit ?? '',
      isLabour: LineItem.isTimeUnit(from?.unit ?? ''),
      taxRateBasisPoints: rate,
    );
  }

  void addLine(LineItem line) => _setLines([...state.draft.lines, line]);

  void replaceLine(int index, LineItem line) =>
      _setLines([...state.draft.lines]..[index] = line);

  void removeLine(int index) =>
      _setLines([...state.draft.lines]..removeAt(index));

  void setReference(String reference) =>
      emit(state.copyWith(draft: state.draft.copyWith(reference: reference)));

  void setNotes(String notes) =>
      emit(state.copyWith(draft: state.draft.copyWith(notes: notes)));

  /// [basisPoints]: 1000 = 10 %.
  void setDiscount(int basisPoints) => emit(
    state.copyWith(
      draft: state.draft.copyWith(discountBasisPoints: basisPoints),
      fieldErrors: Map.of(state.fieldErrors)..remove('discount'),
    ),
  );

  /// [basisPoints]: 1500 = 15 % income tax withheld (IRPF); 0 = none.
  void setWithholding(int basisPoints) => emit(
    state.copyWith(
      draft: state.draft.copyWith(withholdingBasisPoints: basisPoints),
      fieldErrors: Map.of(state.fieldErrors)..remove('withholding'),
    ),
  );

  /// Whether line prices include VAT. Prices stay as typed; the VAT is
  /// then taken out of them instead of added on.
  void setPricesIncludeTax(bool include) => emit(
    state.copyWith(draft: state.draft.copyWith(pricesIncludeTax: include)),
  );

  void setDeposit(int percent) => emit(
    state.copyWith(draft: state.draft.copyWith(depositPercent: percent)),
  );

  void setDueDate(DateTime date) => emit(
    state.copyWith(
      draft: state.draft.copyWith(
        dueDate: DateTime.utc(date.year, date.month, date.day),
      ),
      fieldErrors: Map.of(state.fieldErrors)..remove('dueDate'),
    ),
  );

  Future<void> save() async {
    if (state.isBusy) return;
    emit(state.copyWith(status: EditorStatus.saving, fieldErrors: const {}));
    final result = await _documents.saveDocument(state.draft);
    switch (result) {
      case Ok(value: final doc):
        emit(
          state.copyWith(
            status: EditorStatus.saved,
            savedId: doc.id,
            number: doc.number,
            draft: _draftOf(doc),
          ),
        );
      case Err(failure: ValidationFailure(:final fieldErrors)):
        emit(
          state.copyWith(
            status: EditorStatus.editing,
            fieldErrors: fieldErrors,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(status: EditorStatus.editing, failure: failure));
    }
  }

  void _setLines(List<LineItem> lines) => emit(
    state.copyWith(
      draft: state.draft.copyWith(lines: lines),
      fieldErrors: Map.of(state.fieldErrors)..remove('lines'),
    ),
  );

  DocumentDraft _draftOf(Document doc) => DocumentDraft(
    id: doc.id,
    kind: doc.kind,
    clientId: doc.clientId,
    issueDate: doc.issueDate,
    dueDate: doc.dueDate,
    lines: doc.lines,
    notes: doc.notes,
    depositPercent: doc.depositPercent,
    discountBasisPoints: doc.discountBasisPoints,
    withholdingBasisPoints: doc.withholdingBasisPoints,
    pricesIncludeTax: doc.pricesIncludeTax,
    sourceEstimateId: doc.sourceEstimateId,
    reference: doc.reference,
  );

  DateTime _today() {
    final now = _clock.nowUtc().toLocal();
    return DateTime.utc(now.year, now.month, now.day);
  }
}
