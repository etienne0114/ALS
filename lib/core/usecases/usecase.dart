import 'package:dartz/dartz.dart';
import 'package:angular_leaf_app/core/error/failures.dart';

abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}
