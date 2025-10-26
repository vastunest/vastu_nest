import 'package:json_annotation/json_annotation.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../utils/object_id_converter.dart';

part 'property.g.dart';

@JsonSerializable()
class Property {
  @JsonKey(name: '_id')
  @ObjectIdConverter()
  final ObjectId id;
  final String title;
  final String description;
  final String imageUrl;
  final String location;
  final double price;
  final List<String> features;
  final Map<String, dynamic> vastuDetails;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.location,
    required this.price,
    required this.features,
    required this.vastuDetails,
  });

  factory Property.fromJson(Map<String, dynamic> json) => _$PropertyFromJson(json);
  Map<String, dynamic> toJson() => _$PropertyToJson(this);
}