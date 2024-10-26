import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/core/model/failure/response_failure.dart';
import 'package:cavair_descktop/core/model/failure/standard_failure.dart';
import 'package:cavair_descktop/data/remote/rest_client.dart';
import 'package:cavair_descktop/domain/entities/article/category.dart';
import 'package:cavair_descktop/domain/repos/article/category_repo.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CategoryRepo)
class CategoryRepoImpl implements CategoryRepo {
  CategoryRepoImpl({required RestClient restClient}) : _restClient = restClient;

  final RestClient _restClient;

  @override
  Future<Either<Failure, List<Category>>> getAllCategories() async {
    try {
      final result = await _restClient.getAllCategories();
      if (result.data.success) {
        return Right(result.data.data);
      }
      return Left(ResponseFailure(
          message: '${result.response.data}',
          code: result.response.statusCode!));
    } catch (e) {
      return Left(StandardFailure(message: e.toString()));
    }
  }
}
