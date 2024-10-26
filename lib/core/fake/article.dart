import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';

Article fakeArticle = Article(
  id: 1,
  desc: TranslatedText(
      id: 1,
      en: '..',
      fr: '..',
      ar: '..',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now()),
  name: TranslatedText(
      id: 1,
      en: '..',
      fr: '..',
      ar: '..',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now()),
  label: 'Beef dumpling in hot and sour soup',
  price: 2.99,
  imageUrl:
      'https://images.chinahighlights.com/allpicture/2019/11/62745d5a726045e4a99a3885_cut_750x400_39.webp',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);
