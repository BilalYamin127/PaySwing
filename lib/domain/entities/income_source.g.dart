// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IncomeSource _$IncomeSourceFromJson(Map<String, dynamic> json) =>
    _IncomeSource(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      expectedAmountMinor: (json['expectedAmountMinor'] as num?)?.toInt() ?? 0,
      frequency: $enumDecode(_$IncomeFrequencyEnumMap, json['frequency']),
      nextExpectedDate: json['nextExpectedDate'] == null
          ? null
          : DateTime.parse(json['nextExpectedDate'] as String),
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$IncomeSourceToJson(_IncomeSource instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': instance.name,
      'expectedAmountMinor': instance.expectedAmountMinor,
      'frequency': _$IncomeFrequencyEnumMap[instance.frequency]!,
      'nextExpectedDate': ?instance.nextExpectedDate?.toIso8601String(),
      'isActive': instance.isActive,
    };

const _$IncomeFrequencyEnumMap = {
  IncomeFrequency.weekly: 'weekly',
  IncomeFrequency.biweekly: 'biweekly',
  IncomeFrequency.monthly: 'monthly',
  IncomeFrequency.irregular: 'irregular',
};
