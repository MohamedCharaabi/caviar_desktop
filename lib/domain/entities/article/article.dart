import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';
import 'package:json_annotation/json_annotation.dart';

part 'article.g.dart';

@JsonSerializable()
class Article {
  Article({
    required this.id,
    required this.label,
    required this.imageUrl,
    required this.desc,
    required this.name,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String label;
  @JsonKey(name: 'image')
  final String imageUrl;
  final TranslatedText desc;
  final TranslatedText name;
  final double price;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory Article.fromJson(Map<String, dynamic> json) =>
      _$ArticleFromJson(json);

  Map<String, dynamic> toJson() => _$ArticleToJson(this);
}
