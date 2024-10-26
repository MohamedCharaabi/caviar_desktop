import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/domain/entities/article/category.dart';
import 'package:dartz/dartz.dart';

abstract class CategoryRepo {
  Future<Either<Failure, List<Category>>> getAllCategories();
}
