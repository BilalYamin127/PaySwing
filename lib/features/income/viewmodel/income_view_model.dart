import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/utils/action_result.dart';
import '../../../core/utils/clock.dart';
import '../../../core/utils/date_utils.dart';
import '../../../domain/entities/enums.dart';
import '../../../domain/entities/income_source.dart';
import '../../../domain/entities/transaction_entry.dart';
import '../../../domain/providers/app_data_providers.dart';
import '../../../domain/repositories/repository_providers.dart';
import '../../../domain/services/income_forecast.dart';
import '../../../domain/services/income_schedule.dart';
import '../model/income_models.dart';

part 'income_view_model.freezed.dart';
part 'income_view_model.g.dart';

@freezed
abstract class IncomeState with _$IncomeState {
  const factory IncomeState({
    required DateTime today,
    required List<SourceView> sources,
    required IncomeForecast forecast,

    /// Last months plus this month so far, oldest first.
    required List<MonthIncome> history,
    required String currencyCode,
  }) = _IncomeState;
}

@riverpod
class IncomeViewModel extends _$IncomeViewModel {
  static const historyMonths = 6;

  @override
  Future<IncomeState> build() async {
    final now = ref.watch(clockProvider)();
    final today = DateUtilsX.dateOnly(now);
    final thisMonth = DateUtilsX.startOfMonth(now);
    final from = DateUtilsX.addMonths(thisMonth, -(historyMonths - 1));
    final to = DateUtilsX.endOfMonthExclusive(now);

    final sourcesF = ref.watch(incomeSourcesStreamProvider.future);
    final recentF = ref.watch(recentMonthlyIncomeProvider.future);
    final settingsF = ref.watch(settingsStreamProvider.future);
    final totalsF = ref.watch(monthlyTotalsInRangeProvider(from, to).future);

    final sources = await sourcesF;
    final totals = await totalsF;
    final horizon = DateUtilsX.addMonths(today, 13);

    return IncomeState(
      today: today,
      sources:
          [
            for (final s in sources)
              SourceView(
                source: s,
                nextDate: IncomeSchedule.occurrences(
                  s,
                  today,
                  horizon,
                ).firstOrNull,
              ),
          ]..sort((a, b) {
            if (a.source.isActive != b.source.isActive) {
              return a.source.isActive ? -1 : 1;
            }
            final ad = a.nextDate, bd = b.nextDate;
            if (ad == null || bd == null) return ad == null ? 1 : -1;
            return ad.compareTo(bd);
          }),
      forecast: IncomeForecast.build(
        sources: sources,
        recentMonthlyIncomeMinor: await recentF,
        now: now,
      ),
      history: [
        for (var i = 0; i < historyMonths; i++)
          () {
            final m = DateUtilsX.addMonths(from, i);
            return MonthIncome(
              month: m,
              amountMinor: totals
                  .where(
                    (t) =>
                        t.type == TransactionType.income &&
                        t.year == m.year &&
                        t.month == m.month,
                  )
                  .fold(0, (s, t) => s + t.totalMinor),
            );
          }(),
      ],
      currencyCode: (await settingsF).currencyCode,
    );
  }

  Future<String?> save(IncomeSource source) => runAction(() async {
    final repo = ref.read(incomeSourceRepositoryProvider);
    source.id == null ? await repo.add(source) : await repo.update(source);
  });

  Future<String?> delete(int id) =>
      runAction(() => ref.read(incomeSourceRepositoryProvider).delete(id));

  /// Records money received from [source] and moves its next expected
  /// date forward when this was the expected payment.
  Future<String?> recordPayment(
    IncomeSource source, {
    required int amountMinor,
    DateTime? receivedOn,
  }) => runAction(() {
    final date = receivedOn ?? ref.read(clockProvider)();
    return ref
        .read(incomeSourceRepositoryProvider)
        .recordPayment(
          TransactionEntry(
            type: TransactionType.income,
            amountMinor: amountMinor,
            date: date,
          ),
          source: source,
          nextExpectedDate: IncomeSchedule.nextExpectedAfterPayment(
            source,
            date,
          ),
        );
  });
}
