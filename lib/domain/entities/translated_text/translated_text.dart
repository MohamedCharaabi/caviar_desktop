import 'package:json_annotation/json_annotation.dart';

part 'translated_text.g.dart';

@JsonSerializable()
class TranslatedText {
  TranslatedText(
      {required this.id,
      required this.en,
      required this.fr,
      required this.ar,
      required this.createdAt,
      required this.updatedAt});

  final int id;
  final String en;
  final String fr;
  final String ar;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory TranslatedText.fromJson(Map<String, dynamic> json) =>
      _$TranslatedTextFromJson(json);

  Map<String, dynamic> toJson() => _$TranslatedTextToJson(this);
}
