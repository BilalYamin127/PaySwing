import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

@freezed
abstract class Category with _$Category {
  const factory Category({
    int? id,
    required String name,
    @Default('other') String iconKey,
    required int colorValue,
    @Default(false) bool isEssential,
    @Default(0) int sortOrder,
    @Default(false) bool isArchived,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}
