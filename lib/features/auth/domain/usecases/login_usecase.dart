import 'package:injectable/injectable.dart';

import '../../../../core/result/result.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Input parameters for [LoginUseCase].
class LoginParams {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});
}

/// Validates credentials and delegates login execution to [AuthRepository].
@injectable
class LoginUseCase implements Usecase<UserEntity, LoginParams> {
  final AuthRepository _repository;

  const LoginUseCase(this._repository);

  @override
  Future<Result<UserEntity>> call(LoginParams params) async {
    return _repository.login(email: params.email, password: params.password);
  }
}
