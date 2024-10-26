import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/core/model/failure/response_failure.dart';
import 'package:cavair_descktop/core/model/failure/standard_failure.dart';
import 'package:cavair_descktop/data/remote/rest_client.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/domain/repos/article/article_repo.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ArticleRepo)
class ArticleRepoImpl implements ArticleRepo {
  ArticleRepoImpl({required RestClient restClient}) : _restClient = restClient;

  final RestClient _restClient;

  @override
  Future<Either<Failure, Article>> createOne(
      String label, String image, int desc_txt_id, int name_txt_id) async {
    try {
      final result = await _restClient.createArticle(
          label, desc_txt_id, name_txt_id, image);
      if (result.data.success) {
        return Right(result.data.data);
      }
      return Left(
        ResponseFailure(
          message: '${result.response.data}',
          code: result.response.statusCode!,
        ),
      );
    } catch (e) {
      return Left(StandardFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Article>>> getAllArticles() async {
    try {
      final result = await _restClient.getAllArticles();
      if (result.data.success) {
        return Right(result.data.data);
      }
      return Left(
        ResponseFailure(
          message: '${result.response.data}',
          code: result.response.statusCode!,
        ),
      );
    } catch (e) {
      return Left(StandardFailure(message: e.toString()));
    }
  }
}
