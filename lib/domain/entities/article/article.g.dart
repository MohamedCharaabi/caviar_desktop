// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Article _$ArticleFromJson(Map<String, dynamic> json) => Article(
      id: (json['id'] as num).toInt(),
      label: json['label'] as String,
      imageUrl: json['image'] as String,
      desc: TranslatedText.fromJson(json['desc'] as Map<String, dynamic>),
      name: TranslatedText.fromJson(json['name'] as Map<String, dynamic>),
      price: (json['price'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ArticleToJson(Article instance) => <String, dynamic>{
      'id': instance.id,
      'label': instance.label,
      'image': instance.imageUrl,
      'desc': instance.desc,
      'name': instance.name,
      'price': instance.price,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
