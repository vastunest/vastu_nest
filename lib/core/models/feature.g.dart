// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Feature _$FeatureFromJson(Map<String, dynamic> json) => Feature(
  id: const ObjectIdConverter().fromJson(json['_id'] as String),
  title: json['title'] as String,
  description: json['description'] as String,
  icon: json['icon'] as String,
  benefits: (json['benefits'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$FeatureToJson(Feature instance) => <String, dynamic>{
  '_id': const ObjectIdConverter().toJson(instance.id),
  'title': instance.title,
  'description': instance.description,
  'icon': instance.icon,
  'benefits': instance.benefits,
};
