import 'package:json_annotation/json_annotation.dart';

part 'common_reponse.g.dart';

@JsonSerializable(
  genericArgumentFactories: true,
)
class CommonResponse<T> {
  CommonResponse({required this.data, required this.success});

  factory CommonResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$CommonResponseFromJson(json, fromJsonT);

  @JsonKey(name: 'success')
  final bool success;
  @JsonKey(name: 'data')
  final T data;
}
