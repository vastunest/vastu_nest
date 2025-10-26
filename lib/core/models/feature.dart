import 'package:json_annotation/json_annotation.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../utils/object_id_converter.dart';

part 'feature.g.dart';

@JsonSerializable()
class Feature {
  @JsonKey(name: '_id')
  @ObjectIdConverter()
  final ObjectId id;
  final String title;
  final String description;
  final String icon;
  final List<String> benefits;

  Feature({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.benefits,
  });

  factory Feature.fromJson(Map<String, dynamic> json) => _$FeatureFromJson(json);
  Map<String, dynamic> toJson() => _$FeatureToJson(this);
}