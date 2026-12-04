// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionEntry _$TransactionEntryFromJson(Map<String, dynamic> json) =>
    _TransactionEntry(
      id: (json['id'] as num?)?.toInt(),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      amountMinor: (json['amountMinor'] as num).toInt(),
      categoryId: (json['categoryId'] as num?)?.toInt(),
      sourceId: (json['sourceId'] as num?)?.toInt(),
      recurringItemId: (json['recurringItemId'] as num?)?.toInt(),
      note: json['note'] as String?,
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$TransactionEntryToJson(_TransactionEntry instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'type': _$TransactionTypeEnumMap[instance.type]!,
      'amountMinor': instance.amountMinor,
      'categoryId': ?instance.categoryId,
      'sourceId': ?instance.sourceId,
      'recurringItemId': ?instance.recurringItemId,
      'note': ?instance.note,
      'date': instance.date.toIso8601String(),
    };

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
};
