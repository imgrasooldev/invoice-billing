import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/country_preset.dart';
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
  });

  final SetupStatus status;
  final BusinessProfile profile;

  /// No profile saved yet: the page shows the welcome wording.
  final bool isFirstRun;
  final Map<String, String> fieldErrors;
  final Failure? failure;

  SetupState copyWith({
    SetupStatus? status,
    BusinessProfile? profile,
    bool? isFirstRun,
    Map<String, String>? fieldErrors,
    Failure? failure,
  }) => SetupState(
    status: status ?? this.status,
    profile: profile ?? this.profile,
    isFirstRun: isFirstRun ?? this.isFirstRun,
    fieldErrors: fieldErrors ?? this.fieldErrors,
    failure: failure,
  );

  @override
  List<Object?> get props => [
    status,
    profile,
    isFirstRun,
    fieldErrors,
    failure,
  ];
}

/// First-run business setup, and later "Business details" in Settings.
class SetupCubit extends Cubit<SetupState> {
  new(this._profiles) : super(const SetupState());

  final BusinessProfileRepository _profiles;

  Future<void> start() async {
    final result = await _profiles.getProfile();
    final existing = result.valueOrNull;
    emit(
      state.copyWith(
        status: SetupStatus.editing,
        profile: existing,
        isFirstRun: existing == null,
        failure: result.failureOrNull,
      ),
    );
  }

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
        emit(state.copyWith(status: SetupStatus.saved));
      case Err(failure: ValidationFailure(:final fieldErrors)):
        emit(
          state.copyWith(status: SetupStatus.editing, fieldErrors: fieldErrors),
        );
      case Err(:final failure):
        emit(state.copyWith(status: SetupStatus.editing, failure: failure));
    }
  }

  static bool _changed(String field, BusinessProfile a, BusinessProfile b) =>
      switch (field) {
        'name' => a.name != b.name,
        'vatNumber' =>
          a.vatNumber != b.vatNumber || a.vatRegistered != b.vatRegistered,
        _ => false,
      };
}
