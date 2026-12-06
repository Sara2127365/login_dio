import 'package:login_dio/core/result/result.dart';

abstract interface class Usecase<T, Params> {
  Future<Result<T>> call(Params params);
}
