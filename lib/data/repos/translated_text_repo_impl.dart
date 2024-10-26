import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/core/model/failure/response_failure.dart';
import 'package:cavair_descktop/core/model/failure/standard_failure.dart';
import 'package:cavair_descktop/data/remote/rest_client.dart';
import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';
import 'package:cavair_descktop/domain/repos/translated_text_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: TranslatedTextRepo)
class TranslatedTextRepoImpl implements TranslatedTextRepo {
  TranslatedTextRepoImpl({required RestClient restClient})
      : _restClient = restClient;

  final RestClient _restClient;

  @override
  Future<Either<Failure, TranslatedText>> createOne(
      String en, String fr, String ar) async {
    try {
      final result = await _restClient.createTranslatedText({
        'en': en,
        'fr': fr,
        'ar': ar,
      });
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
