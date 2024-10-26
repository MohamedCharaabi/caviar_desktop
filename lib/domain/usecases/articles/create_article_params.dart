import 'package:json_annotation/json_annotation.dart';

part 'create_article_params.g.dart';

@JsonSerializable()
class CreateArticleParams {
  CreateArticleParams(
      {required this.label,
      required this.desc_fr,
      required this.desc_en,
      required this.desc_ar,
      required this.name_en,
      required this.name_fr,
      required this.name_ar,
      required this.image,
      required this.price});

  final String label;
  final String desc_fr;
  final String desc_en;
  final String desc_ar;
  final String image;
  final String name_en;
  final String name_fr;
  final String name_ar;
  final double price;

  factory CreateArticleParams.fromJson(Map<String, dynamic> json) =>
      _$CreateArticleParamsFromJson(json);
}
