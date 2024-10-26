import 'dart:async';

import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/domain/entities/article/article.dart';
import 'package:dartz/dartz.dart';

abstract class ArticleRepo {
  Future<Either<Failure, List<Article>>> getAllArticles();

  Future<Either<Failure, Article>> createOne(
    String label,
    String image,
    int desc_txt_id,
    int name_txt_id,
  );
}
