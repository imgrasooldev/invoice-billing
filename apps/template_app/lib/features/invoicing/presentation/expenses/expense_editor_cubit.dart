import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kit_core/kit_core.dart';

import '../../domain/entities/business_profile.dart';
import '../../domain/entities/document_totals.dart';
import '../../domain/entities/expense.dart';
import '../../domain/entities/line_item.dart';
import '../../domain/repositories/invoicing_repositories.dart';

enum ExpenseEditorStatus { loading, editing, saving, saved, deleted, failure }

class ExpenseEditorState extends Equatable {
  const new({
    required this.draft,
    this.status = ExpenseEditorStatus.loading,
    this.profile,
    this.fieldErrors = const {},
    this.failure,
    this.tripRateMinor = 0,
  });

  final ExpenseEditorStatus status;
  final ExpenseDraft draft;
  final BusinessProfile? profile;
  final Map<String, String> fieldErrors;
  final Failure? failure;

  /// Mileage: what one km (or mile) is claimed at on this trip.
  final int tripRateMinor;

  bool get isBusy =>
      status == ExpenseEditorStatus.loading ||
      status == ExpenseEditorStatus.saving;

  ExpenseEditorState copyWith({
    ExpenseEditorStatus? status,
    ExpenseDraft? draft,
    BusinessProfile? profile,
    Map<String, String>? fieldErrors,
    Failure? failure,
    int? tripRateMinor,
  }) => ExpenseEditorState(
    status: status ?? this.status,
    draft: draft ?? this.draft,
    profile: profile ?? this.profile,
    fieldErrors: fieldErrors ?? this.fieldErrors,
    failure: failure,
    tripRateMinor: tripRateMinor ?? this.tripRateMinor,
  );

  @override
  List<Object?> get props => [
    status,
    draft,
    profile,
    fieldErrors,
    failure,
    tripRateMinor,
  ];
}

/// Add or change one expense.
class ExpenseEditorCubit extends Cubit<ExpenseEditorState> {
  new(this._expenses, this._profiles, this._clock)
    : super(
        ExpenseEditorState(
          draft: ExpenseDraft(spentOn: DateTime.utc(2000), currencyCode: 'EUR'),
        ),
      );

  final ExpenseRepository _expenses;
  final BusinessProfileRepository _profiles;
  final Clock _clock;

  /// A new expense dated today when [expenseId] is null, else that one.
  Future<void> start({String? expenseId}) async {
    final profile = (await _profiles.getProfile()).valueOrNull;
    if (expenseId == null) {
      final now = _clock.nowUtc().toLocal();
      emit(
        state.copyWith(
          status: ExpenseEditorStatus.editing,
          profile: profile,
          tripRateMinor: profile?.tripRateMinor ?? 0,
          draft: ExpenseDraft(
            spentOn: DateTime.utc(now.year, now.month, now.day),
            currencyCode: profile?.currencyCode ?? 'EUR',
          ),
        ),
      );
      return;
    }
    switch (await _expenses.getExpense(expenseId)) {
      case Ok(value: final expense):
        emit(
          state.copyWith(
            status: ExpenseEditorStatus.editing,
            profile: profile,
            draft: ExpenseDraft.fromExpense(expense),
            // The rate this trip was claimed at.
            tripRateMinor: expense.distanceMilli > 0
                ? roundDiv(expense.amountMinor * 1000, expense.distanceMilli)
                : profile?.tripRateMinor ?? 0,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(status: ExpenseEditorStatus.failure, failure: failure),
        );
    }
  }

  void setDate(DateTime date) => _update(
    state.draft.copyWith(
      spentOn: DateTime.utc(date.year, date.month, date.day),
    ),
  );

  /// Choosing mileage drops VAT (a flat rate carries none) and works the
  /// amount out from the distance.
  void setCategory(ExpenseCategory category) {
    final trip = category == ExpenseCategory.mileage;
    _update(
      state.draft.copyWith(
        category: category,
        vatMinor: trip ? 0 : null,
        amountMinor: trip ? _tripAmount(state.draft.distanceMilli) : null,
      ),
    );
  }

  /// Mileage: [milli] thousandths of a km (or mile).
  void setDistance(int milli) => _update(
    state.draft.copyWith(distanceMilli: milli, amountMinor: _tripAmount(milli)),
    clears: 'distance',
  );

  void setTripRate(int minor) {
    emit(state.copyWith(tripRateMinor: minor));
    setDistance(state.draft.distanceMilli);
  }

  int _tripAmount(int milli) => roundDiv(milli * state.tripRateMinor, 1000);

  void setSupplier(String value) =>
      _update(state.draft.copyWith(supplier: value), clears: 'supplier');

  void setDescription(String value) =>
      _update(state.draft.copyWith(description: value), clears: 'supplier');

  void setAmount(int minor) =>
      _update(state.draft.copyWith(amountMinor: minor), clears: 'amount');

  void setVat(int minor) =>
      _update(state.draft.copyWith(vatMinor: minor), clears: 'vat');

  /// The VAT inside the amount at [rateBasisPoints] (the receipt's rate).
  void vatFromRate(int rateBasisPoints) => setVat(
    DocumentTotals.includedTax(state.draft.amountMinor, rateBasisPoints),
  );

  void setReceipt(Uint8List jpg) =>
      _update(state.draft.copyWith(receiptJpg: jpg));

  void removeReceipt() => _update(state.draft.copyWith(clearReceipt: true));

  Future<void> save() async {
    if (state.isBusy) return;
    emit(
      state.copyWith(status: ExpenseEditorStatus.saving, fieldErrors: const {}),
    );
    switch (await _expenses.saveExpense(state.draft)) {
      case Ok(value: final expense):
        emit(
          state.copyWith(
            status: ExpenseEditorStatus.saved,
            draft: ExpenseDraft.fromExpense(expense),
          ),
        );
      case Err(failure: ValidationFailure(:final fieldErrors)):
        emit(
          state.copyWith(
            status: ExpenseEditorStatus.editing,
            fieldErrors: fieldErrors,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(status: ExpenseEditorStatus.editing, failure: failure),
        );
    }
  }

  Future<void> delete() async {
    final id = state.draft.id;
    if (id == null || state.isBusy) return;
    switch (await _expenses.deleteExpense(id)) {
      case Ok():
        emit(state.copyWith(status: ExpenseEditorStatus.deleted));
      case Err(:final failure):
        emit(state.copyWith(failure: failure));
    }
  }

  void _update(ExpenseDraft draft, {String? clears}) => emit(
    state.copyWith(
      draft: draft,
      fieldErrors: clears == null
          ? state.fieldErrors
          : (Map.of(state.fieldErrors)..remove(clears)),
    ),
  );
}
