import 'package:cavair_descktop/core/model/failure/failure.dart';

class StandardFailure extends Failure {
  StandardFailure({required super.message, super.code = 1});

  @override
  String formatedError() {
    return 'StandardFailure ($code): $message';
  }
}
