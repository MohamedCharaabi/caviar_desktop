import 'package:cavair_descktop/core/model/failure/failure.dart';

class ResponseFailure extends Failure {
  ResponseFailure({required super.message, required super.code});

  @override
  String formatedError() {
    return 'ResponseFailure ($code): $message';
  }
}
