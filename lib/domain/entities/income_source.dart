import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'income_source.freezed.dart';
part 'income_source.g.dart';

@freezed
abstract class IncomeSource with _$IncomeSource {
  const factory IncomeSource({
    int? id,
    required String name,
    @Default(0) int expectedAmountMinor,
    required IncomeFrequency frequency,
    DateTime? nextExpectedDate,
    @Default(true) bool isActive,
  }) = _IncomeSource;

  factory IncomeSource.fromJson(Map<String, dynamic> json) =>
      _$IncomeSourceFromJson(json);
}
