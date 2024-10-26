import 'package:cavair_descktop/core/model/failure/failure.dart';

class UnknownFailure extends Failure {
  UnknownFailure({required super.message, super.code = -1});

  @override
  String formatedError() {
    return 'UnknownFailure ($code): $message';
  }
}
