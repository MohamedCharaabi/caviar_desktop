import 'package:cavair_descktop/core/model/failure/failure.dart';
import 'package:cavair_descktop/domain/entities/translated_text/translated_text.dart';
import 'package:dartz/dartz.dart';

abstract class TranslatedTextRepo {
  Future<Either<Failure, TranslatedText>> createOne(
    String en,
    String fr,
    String ar,
  );
}
