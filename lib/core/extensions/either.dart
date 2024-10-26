import 'package:dartz/dartz.dart';

extension EitherExtension<L, R> on Either<L, R> {
  L get left => fold((l) => l, (r) => throw Exception('Either is not Left'));

  R get right => fold((l) => throw Exception('Either is not Right'), (r) => r);
}
