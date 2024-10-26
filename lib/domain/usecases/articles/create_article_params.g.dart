// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_article_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateArticleParams _$CreateArticleParamsFromJson(Map<String, dynamic> json) =>
    CreateArticleParams(
      label: json['label'] as String,
      desc_fr: json['desc_fr'] as String,
      desc_en: json['desc_en'] as String,
      desc_ar: json['desc_ar'] as String,
      name_en: json['name_en'] as String,
      name_fr: json['name_fr'] as String,
      name_ar: json['name_ar'] as String,
      image: json['image'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$CreateArticleParamsToJson(
        CreateArticleParams instance) =>
    <String, dynamic>{
      'label': instance.label,
      'desc_fr': instance.desc_fr,
      'desc_en': instance.desc_en,
      'desc_ar': instance.desc_ar,
      'image': instance.image,
      'name_en': instance.name_en,
      'name_fr': instance.name_fr,
      'name_ar': instance.name_ar,
      'price': instance.price,
    };
