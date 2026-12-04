// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Category _$CategoryFromJson(Map<String, dynamic> json) => _Category(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  iconKey: json['iconKey'] as String? ?? 'other',
  colorValue: (json['colorValue'] as num).toInt(),
  isEssential: json['isEssential'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
  isArchived: json['isArchived'] as bool? ?? false,
);

Map<String, dynamic> _$CategoryToJson(_Category instance) => <String, dynamic>{
  'id': ?instance.id,
  'name': instance.name,
  'iconKey': instance.iconKey,
  'colorValue': instance.colorValue,
  'isEssential': instance.isEssential,
  'sortOrder': instance.sortOrder,
  'isArchived': instance.isArchived,
};
