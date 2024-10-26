import 'package:flutter/material.dart';

abstract class UseCaseNoParamNoResult {
  Future<void> call();
}

abstract class UseCaseNoResult<T> {
  Future<void> call(T param);
}

abstract class UseCaseNoParam<R> {
  Future<R> call();
}

abstract class UseCase<P, R> {
  Future<R> call(P param);
}
