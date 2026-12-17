import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document.dart';
import '../../domain/repositories/invoicing_repositories.dart';

enum PreviewStatus { loading, ready, failure }

class DocumentPreviewState extends Equatable {
  const new({
    this.status = PreviewStatus.loading,
    this.document,
    this.profile,
    this.isWorking = false,
    this.openedDraftId,
    this.failure,
  });

  final PreviewStatus status;
  final Document? document;
  final BusinessProfile? profile;
  final bool isWorking;

  /// Set after "Turn into invoice": the page opens that invoice.
  final String? openedDraftId;
  final Failure? failure;

  DocumentPreviewState copyWith({
    PreviewStatus? status,
    Document? document,
    BusinessProfile? profile,
    bool? isWorking,
    String? openedDraftId,
    Failure? failure,
  }) => DocumentPreviewState(
    status: status ?? this.status,
    document: document ?? this.document,
    profile: profile ?? this.profile,
    isWorking: isWorking ?? this.isWorking,
    openedDraftId: openedDraftId ?? this.openedDraftId,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    status,
    document,
    profile,
    isWorking,
    openedDraftId,
    failure,
  ];
}

/// One document: its PDF and what can happen to it next.
class DocumentPreviewCubit extends Cubit<DocumentPreviewState> {
  new(this._documents, this._profiles) : super(const DocumentPreviewState());

  final DocumentRepository _documents;
  final BusinessProfileRepository _profiles;

  Future<void> start(String id) async {
    final profile = (await _profiles.getProfile()).valueOrNull;
    final result = await _documents.getDocument(id);
    emit(switch (result) {
      Ok(value: final doc) => state.copyWith(
        status: PreviewStatus.ready,
        document: doc,
        profile: profile,
      ),
      Err(:final failure) => state.copyWith(
        status: PreviewStatus.failure,
        failure: failure,
      ),
    });
  }

  /// After sharing: a draft becomes sent. Other states stay as they are.
  Future<void> markSentIfDraft() async {
    if (state.document?.status == DocumentStatus.draft) {
      await _change(DocumentStatus.sent);
    }
  }

  Future<void> markPaid() => _change(DocumentStatus.paid);

  Future<void> markAccepted() => _change(DocumentStatus.accepted);

  Future<void> voidDocument() => _change(DocumentStatus.voided);

  /// A copy as a new draft, opened in the editor.
  Future<void> duplicate() async {
    final doc = state.document;
    if (doc == null || state.isWorking) return;
    emit(state.copyWith(isWorking: true));
    final result = await _documents.duplicate(doc.id);
    emit(
      state.copyWith(
        isWorking: false,
        openedDraftId: result.valueOrNull?.id,
        failure: result.failureOrNull,
      ),
    );
  }

  Future<void> convertToInvoice() async {
    final doc = state.document;
    if (doc == null || state.isWorking) return;
    emit(state.copyWith(isWorking: true));
    final result = await _documents.convertToInvoice(doc.id);
    emit(
      state.copyWith(
        isWorking: false,
        openedDraftId: result.valueOrNull?.id,
        failure: result.failureOrNull,
      ),
    );
  }

  Future<void> _change(DocumentStatus status) async {
    final doc = state.document;
    if (doc == null || state.isWorking) return;
    emit(state.copyWith(isWorking: true));
    final result = await _documents.setStatus(doc.id, status);
    emit(
      state.copyWith(
        isWorking: false,
        document: result.valueOrNull,
        failure: result.failureOrNull,
      ),
    );
  }
}
