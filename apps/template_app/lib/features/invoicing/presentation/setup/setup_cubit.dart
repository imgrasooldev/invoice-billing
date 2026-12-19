import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/country_preset.dart';
import '../../domain/entities/document.dart';
import '../../domain/entities/document_style.dart';
import '../../domain/entities/trade.dart';
import '../../domain/repositories/invoicing_repositories.dart';

enum SetupStatus { loading, editing, saving, saved }

class SetupState extends Equatable {
  const new({
    this.status = SetupStatus.loading,
    this.profile = const BusinessProfile(
      name: '',
      countryCode: 'IE',
      currencyCode: 'EUR',
      trade: Trade.plumber,
      defaultTaxRateBasisPoints: 2300,
    ),
    this.isFirstRun = true,
    this.fieldErrors = const {},
    this.failure,
    this.nextNumbers = const {},
    this.savedNextNumbers = const {},
  });

  final SetupStatus status;
  final BusinessProfile profile;

  /// No profile saved yet: the page shows the welcome wording.
  final bool isFirstRun;
  final Map<String, String> fieldErrors;
  final Failure? failure;

  /// The number the next document of each kind gets this year, as edited.
  final Map<DocumentKind, int> nextNumbers;

  /// The same, as stored: only changed ones are saved.
  final Map<DocumentKind, int> savedNextNumbers;

  SetupState copyWith({
    SetupStatus? status,
    BusinessProfile? profile,
    bool? isFirstRun,
    Map<String, String>? fieldErrors,
    Failure? failure,
    Map<DocumentKind, int>? nextNumbers,
    Map<DocumentKind, int>? savedNextNumbers,
  }) => SetupState(
    status: status ?? this.status,
    profile: profile ?? this.profile,
    isFirstRun: isFirstRun ?? this.isFirstRun,
    fieldErrors: fieldErrors ?? this.fieldErrors,
    failure: failure,
    nextNumbers: nextNumbers ?? this.nextNumbers,
    savedNextNumbers: savedNextNumbers ?? this.savedNextNumbers,
  );

  @override
  List<Object?> get props => [
    status,
    profile,
    isFirstRun,
    fieldErrors,
    failure,
    nextNumbers,
    savedNextNumbers,
  ];
}

/// First-run business setup, and later "Business details" in Settings.
class SetupCubit extends Cubit<SetupState> {
  new(this._profiles, {this._documents}) : super(const SetupState());

  final BusinessProfileRepository _profiles;

  /// For the "next number" settings; without it they are hidden.
  final DocumentRepository? _documents;

  Future<void> start() async {
    final result = await _profiles.getProfile();
    final existing = result.valueOrNull;
    final numbers = <DocumentKind, int>{};
    if (existing != null && _documents != null) {
      for (final kind in DocumentKind.values) {
        final next = (await _documents.nextNumber(kind)).valueOrNull;
        if (next != null) numbers[kind] = next;
      }
    }
    emit(
      state.copyWith(
        status: SetupStatus.editing,
        profile: existing,
        isFirstRun: existing == null,
        failure: result.failureOrNull,
        nextNumbers: numbers,
        savedNextNumbers: numbers,
      ),
    );
  }

  void setNextNumber(DocumentKind kind, int next) => emit(
    state.copyWith(
      nextNumbers: {...state.nextNumbers, kind: next},
      fieldErrors: Map.of(state.fieldErrors)..remove('next.${kind.name}'),
    ),
  );

  void update(BusinessProfile Function(BusinessProfile) change) {
    final next = change(state.profile);
    final errors = Map.of(state.fieldErrors)
      ..removeWhere((field, _) => _changed(field, state.profile, next));
    emit(state.copyWith(profile: next, fieldErrors: errors));
  }

  /// Picking a country also sets its currency and usual VAT rate.
  void selectCountry(CountryPreset country) => update(
    (p) => p.copyWith(
      countryCode: country.code,
      currencyCode: country.currencyCode,
      defaultTaxRateBasisPoints: country.standardRateBasisPoints,
      paperSize: const {'US', 'CA'}.contains(country.code)
          ? PaperSize.letter
          : PaperSize.a4,
    ),
  );

  /// Checks the details so far without saving (the wizard's "Continue").
  /// Shows the problems and returns false when there are any.
  bool checkDetails() {
    final failure = state.profile.validate();
    if (failure == null) return true;
    emit(state.copyWith(fieldErrors: failure.fieldErrors));
    return false;
  }

  Future<void> save() async {
    if (state.status == SetupStatus.saving) return;
    emit(state.copyWith(status: SetupStatus.saving, fieldErrors: const {}));
    final result = await _profiles.saveProfile(state.profile);
    switch (result) {
      case Ok():
        final numberErrors = await _saveNextNumbers();
        if (numberErrors.isNotEmpty) {
          emit(
            state.copyWith(
              status: SetupStatus.editing,
              fieldErrors: numberErrors,
            ),
          );
          return;
        }
        emit(state.copyWith(status: SetupStatus.saved));
      case Err(failure: ValidationFailure(:final fieldErrors)):
        emit(
          state.copyWith(status: SetupStatus.editing, fieldErrors: fieldErrors),
        );
      case Err(:final failure):
        emit(state.copyWith(status: SetupStatus.editing, failure: failure));
    }
  }

  Future<Map<String, String>> _saveNextNumbers() async {
    final documents = _documents;
    if (documents == null) return const {};
    final errors = <String, String>{};
    final saved = Map.of(state.savedNextNumbers);
    for (final MapEntry(key: kind, value: next) in state.nextNumbers.entries) {
      if (saved[kind] == next) continue;
      final result = await documents.setNextNumber(kind, next);
      if (result.isOk) {
        saved[kind] = next;
      } else {
        errors['next.${kind.name}'] = DocumentDraft.numberAlreadyUsed;
      }
    }
    emit(state.copyWith(savedNextNumbers: saved));
    return errors;
  }

  static bool _changed(String field, BusinessProfile a, BusinessProfile b) =>
      switch (field) {
        'name' => a.name != b.name,
        'vatNumber' =>
          a.vatNumber != b.vatNumber || a.vatRegistered != b.vatRegistered,
        'invoicePrefix' => a.invoicePrefix != b.invoicePrefix,
        'estimatePrefix' => a.estimatePrefix != b.estimatePrefix,
        'creditNotePrefix' => a.creditNotePrefix != b.creditNotePrefix,
        'iban' => a.iban != b.iban,
        'bic' => a.bic != b.bic,
        _ => false,
      };
}
