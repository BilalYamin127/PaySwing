// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecurringItem _$RecurringItemFromJson(Map<String, dynamic> json) =>
    _RecurringItem(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      amountMinor: (json['amountMinor'] as num).toInt(),
      frequency: $enumDecode(_$BillFrequencyEnumMap, json['frequency']),
      dueDay: (json['dueDay'] as num).toInt(),
      dueMonth: (json['dueMonth'] as num?)?.toInt(),
      categoryId: (json['categoryId'] as num?)?.toInt(),
      isEssential: json['isEssential'] as bool? ?? true,
      reminderEnabled: json['reminderEnabled'] as bool? ?? true,
      lastPaidDueDate: json['lastPaidDueDate'] == null
          ? null
          : DateTime.parse(json['lastPaidDueDate'] as String),
      isActive: json['isActive'] as bool? ?? true,
    );

Map<String, dynamic> _$RecurringItemToJson(_RecurringItem instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': instance.name,
      'amountMinor': instance.amountMinor,
      'frequency': _$BillFrequencyEnumMap[instance.frequency]!,
      'dueDay': instance.dueDay,
      'dueMonth': ?instance.dueMonth,
      'categoryId': ?instance.categoryId,
      'isEssential': instance.isEssential,
      'reminderEnabled': instance.reminderEnabled,
      'lastPaidDueDate': ?instance.lastPaidDueDate?.toIso8601String(),
      'isActive': instance.isActive,
    };

const _$BillFrequencyEnumMap = {
  BillFrequency.weekly: 'weekly',
  BillFrequency.monthly: 'monthly',
  BillFrequency.yearly: 'yearly',
};
