import '../../../domain/entities/enums.dart';

String incomeFrequencyLabel(IncomeFrequency f) => switch (f) {
  IncomeFrequency.weekly => 'Weekly',
  IncomeFrequency.biweekly => 'Every 2 weeks',
  IncomeFrequency.monthly => 'Monthly',
  IncomeFrequency.irregular => 'Irregular',
};
