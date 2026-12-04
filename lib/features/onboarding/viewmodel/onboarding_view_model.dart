import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/money.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/income_source.dart';
import '../../../domain/repositories/repository_providers.dart';

part 'onboarding_view_model.freezed.dart';
part 'onboarding_view_model.g.dart';

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(0) int page,
    required String currencyCode,
    @Default('') String balanceText,
    @Default('') String incomeName,
    @Default('') String incomeAmountText,
    @Default(IncomeFrequency.monthly) IncomeFrequency frequency,
    DateTime? nextIncomeDate,
    @Default(false) bool isSaving,
    String? error,
  }) = _OnboardingState;

  const OnboardingState._();

  static const pageCount = 3;
  bool get isLastPage => page == pageCount - 1;
}

/// Three skippable pages: welcome, money now, next income.
@riverpod
class OnboardingViewModel extends _$OnboardingViewModel {
  @override
  OnboardingState build() => OnboardingState(
    currencyCode: _localCurrency(),
    nextIncomeDate: DateTime(
      ref.read(clockProvider)().year,
      ref.read(clockProvider)().month,
      ref.read(clockProvider)().day + 7,
    ),
  );

  String _localCurrency() {
    try {
      final code = NumberFormat.simpleCurrency(locale: Intl.getCurrentLocale())
          .currencyName;
      if (code != null && supportedCurrencies.contains(code)) return code;
    } catch (_) {
      // Unknown locale: fall back below.
    }
    return 'USD';
  }

  void goTo(int page) => state = state.copyWith(
    page: page.clamp(0, OnboardingState.pageCount - 1),
    error: null,
  );
  void next() => goTo(state.page + 1);
  void back() => goTo(state.page - 1);

  void setCurrency(String code) => state = state.copyWith(currencyCode: code);
  void setBalanceText(String v) =>
      state = state.copyWith(balanceText: v, error: null);
  void setIncomeName(String v) =>
      state = state.copyWith(incomeName: v, error: null);
  void setIncomeAmountText(String v) =>
      state = state.copyWith(incomeAmountText: v, error: null);
  void setFrequency(IncomeFrequency f) => state = state.copyWith(frequency: f);
  void setNextIncomeDate(DateTime d) =>
      state = state.copyWith(nextIncomeDate: d);

  /// Skips setup; the user can add everything later.
  Future<bool> skip() => _complete(saveDetails: false);

  /// Saves what the user entered. Returns false and sets [OnboardingState.error]
  /// when something is invalid.
  Future<bool> finish() => _complete(saveDetails: true);

  Future<bool> _complete({required bool saveDetails}) async {
    final s = state;
    state = s.copyWith(isSaving: true, error: null);
    try {
      final settingsRepo = ref.read(settingsRepositoryProvider);
      var settings = (await settingsRepo.get()).copyWith(
        onboardingComplete: true,
        currencyCode: s.currencyCode,
      );
      if (saveDetails) {
        final balance = s.balanceText.trim().isEmpty
            ? 0
            : Money.parse(s.balanceText, s.currencyCode);
        if (balance == null) {
          throw const ValidationFailure('Enter how much money you have now.');
        }
        settings = settings.copyWith(startingBalanceMinor: balance);
        if (s.incomeName.trim().isNotEmpty) {
          final amount = s.incomeAmountText.trim().isEmpty
              ? 0
              : Money.parse(s.incomeAmountText, s.currencyCode);
          if (amount == null) {
            throw const ValidationFailure('Enter a valid expected amount.');
          }
          await ref
              .read(incomeSourceRepositoryProvider)
              .add(
                IncomeSource(
                  name: s.incomeName,
                  expectedAmountMinor: amount,
                  frequency: s.frequency,
                  nextExpectedDate: s.nextIncomeDate,
                ),
              );
        }
      }
      await settingsRepo.save(settings);
      return true;
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(error: userMessageFor(e), isSaving: false);
      }
      return false;
    } finally {
      if (ref.mounted && state.isSaving) {
        state = state.copyWith(isSaving: false);
      }
    }
  }
}
