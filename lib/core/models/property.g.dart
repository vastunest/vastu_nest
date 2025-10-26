// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Property _$PropertyFromJson(Map<String, dynamic> json) => Property(
  id: const ObjectIdConverter().fromJson(json['_id'] as String),
  title: json['title'] as String,
  description: json['description'] as String,
  imageUrl: json['imageUrl'] as String,
  location: json['location'] as String,
  price: (json['price'] as num).toDouble(),
  features: (json['features'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  vastuDetails: json['vastuDetails'] as Map<String, dynamic>,
);

Map<String, dynamic> _$PropertyToJson(Property instance) => <String, dynamic>{
  '_id': const ObjectIdConverter().toJson(instance.id),
  'title': instance.title,
  'description': instance.description,
  'imageUrl': instance.imageUrl,
  'location': instance.location,
  'price': instance.price,
  'features': instance.features,
  'vastuDetails': instance.vastuDetails,
};
