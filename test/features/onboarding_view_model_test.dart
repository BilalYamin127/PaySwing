import 'package:flutter_test/flutter_test.dart';
import 'package:payswing/domain/entities/enums.dart';
import 'package:payswing/domain/repositories/repository_providers.dart';
import 'package:payswing/features/onboarding/viewmodel/onboarding_view_model.dart';

import '../helpers/test_container.dart';

void main() {
  late TestApp app;
  setUp(() {
    app = createTestApp();
    app.listen(onboardingViewModelProvider);
  });

  OnboardingViewModel vm() => app.read(onboardingViewModelProvider.notifier);
  OnboardingState state() => app.read(onboardingViewModelProvider);

  test('starts on page one with a default next income date', () {
    expect(state().page, 0);
    expect(state().currencyCode, isNotEmpty);
    expect(state().nextIncomeDate, DateTime(2026, 5, 21));
  });

  test('page navigation is clamped', () {
    vm().back();
    expect(state().page, 0);
    vm()
      ..next()
      ..next()
      ..next();
    expect(state().page, 2);
    expect(state().isLastPage, isTrue);
  });

  test('finish saves balance, currency and first income source', () async {
    vm()
      ..setCurrency('EUR')
      ..setBalanceText('1.234,56')
      ..setIncomeName('Shop sales')
      ..setIncomeAmountText('800')
      ..setFrequency(IncomeFrequency.weekly)
      ..setNextIncomeDate(DateTime(2026, 5, 18));
    expect(await vm().finish(), isTrue);
    final s = await app.read(settingsRepositoryProvider).get();
    expect(s.onboardingComplete, isTrue);
    expect(s.currencyCode, 'EUR');
    expect(s.startingBalanceMinor, 123456);
    final source =
        (await app.read(incomeSourceRepositoryProvider).getAll()).single;
    expect(source.name, 'Shop sales');
    expect(source.expectedAmountMinor, 80000);
    expect(source.frequency, IncomeFrequency.weekly);
    expect(source.nextExpectedDate, DateTime(2026, 5, 18));
  });

  test('invalid balance keeps the user on onboarding with a message', () async {
    vm().setBalanceText('lots');
    expect(await vm().finish(), isFalse);
    expect(state().error, 'Enter how much money you have now.');
    expect(state().isSaving, isFalse);
    expect(
      (await app.read(settingsRepositoryProvider).get()).onboardingComplete,
      isFalse,
    );
  });

  test('income source is optional', () async {
    vm().setBalanceText('300');
    expect(await vm().finish(), isTrue);
    expect(await app.read(incomeSourceRepositoryProvider).getAll(), isEmpty);
  });

  test('skip only marks onboarding done', () async {
    vm().setBalanceText('999');
    expect(await vm().skip(), isTrue);
    final s = await app.read(settingsRepositoryProvider).get();
    expect(s.onboardingComplete, isTrue);
    expect(s.startingBalanceMinor, 0);
  });
}
