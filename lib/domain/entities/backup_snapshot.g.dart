// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackupSnapshot _$BackupSnapshotFromJson(Map<String, dynamic> json) =>
    _BackupSnapshot(
      app: json['app'] as String? ?? 'PaySwing',
      formatVersion: (json['formatVersion'] as num).toInt(),
      exportedAt: DateTime.parse(json['exportedAt'] as String),
      settings: AppSettings.fromJson(json['settings'] as Map<String, dynamic>),
      categories: (json['categories'] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      incomeSources: (json['incomeSources'] as List<dynamic>)
          .map((e) => IncomeSource.fromJson(e as Map<String, dynamic>))
          .toList(),
      recurringItems: (json['recurringItems'] as List<dynamic>)
          .map((e) => RecurringItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      transactions: (json['transactions'] as List<dynamic>)
          .map((e) => TransactionEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BackupSnapshotToJson(_BackupSnapshot instance) =>
    <String, dynamic>{
      'app': instance.app,
      'formatVersion': instance.formatVersion,
      'exportedAt': instance.exportedAt.toIso8601String(),
      'settings': instance.settings.toJson(),
      'categories': instance.categories.map((e) => e.toJson()).toList(),
      'incomeSources': instance.incomeSources.map((e) => e.toJson()).toList(),
      'recurringItems': instance.recurringItems.map((e) => e.toJson()).toList(),
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
    };
