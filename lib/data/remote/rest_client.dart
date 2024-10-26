import 'package:cavair_descktop/core/constants/app_strings.dart';
import 'package:cavair_descktop/data/remote/models/common_reponse.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/domain/entities/article/category.dart';
import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';
import 'package:dio/dio.dart';

import 'package:retrofit/retrofit.dart';

part 'rest_client.g.dart';

@RestApi(baseUrl: AppStrings.baseUrl)
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

// txt
  @POST('/txt')
  Future<HttpResponse<CommonResponse<TranslatedText>>> createTranslatedText(
      @Body() Map<String, dynamic> body);

// articles

  @GET('/articles')
  Future<HttpResponse<CommonResponse<List<Article>>>> getAllArticles();

  @POST('/articles')
  Future<HttpResponse<CommonResponse<Article>>> createArticle(
      @Field() String label,
      @Field() int desc_txt_id,
      @Field() int name_txt_id,
      @Field() String image);

// categories
  @GET('/categories')
  Future<HttpResponse<CommonResponse<List<Category>>>> getAllCategories();
}
