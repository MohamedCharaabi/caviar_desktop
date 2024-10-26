// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'translated_text.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TranslatedText _$TranslatedTextFromJson(Map<String, dynamic> json) =>
    TranslatedText(
      id: (json['id'] as num).toInt(),
      en: json['en'] as String,
      fr: json['fr'] as String,
      ar: json['ar'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$TranslatedTextToJson(TranslatedText instance) =>
    <String, dynamic>{
      'id': instance.id,
      'en': instance.en,
      'fr': instance.fr,
      'ar': instance.ar,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
