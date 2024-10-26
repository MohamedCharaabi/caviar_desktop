import 'package:cavair_descktop/core/extensions/either.dart';
import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:cavair_descktop/domain/interfaces/use_case.dart';
import 'package:cavair_descktop/domain/repos/article/article_repo.dart';
import 'package:cavair_descktop/domain/repos/translated_text_repo.dart';
import 'package:cavair_descktop/domain/usecases/articles/create_article_params.dart';
import 'package:dartz/dartz.dart';

class CreateArticleUseCase
    implements UseCase<CreateArticleParams, Either<Failure, Article>> {
  CreateArticleUseCase(
      {required ArticleRepo articleRepo,
      required TranslatedTextRepo translatedTextRepo})
      : _articleRepo = articleRepo,
        _translatedTextRepo = translatedTextRepo;

  final ArticleRepo _articleRepo;

  final TranslatedTextRepo _translatedTextRepo;

  @override
  Future<Either<Failure, Article>> call(CreateArticleParams param) async {
    final translatedNameResult = await _translatedTextRepo.createOne(
        param.name_en, param.name_fr, param.name_ar);

    if (translatedNameResult.isLeft()) {
      return left(translatedNameResult.left);
    }

    final translatedDescResult = await _translatedTextRepo.createOne(
        param.desc_en, param.desc_fr, param.desc_ar);

    if (translatedDescResult.isLeft()) {
      return left(translatedDescResult.left);
    }

    final articleResult = await _articleRepo.createOne(
      param.label,
      param.image,
      translatedDescResult.right.id,
      translatedNameResult.right.id,
    );

    return articleResult;
  }
}
