import '../../../../core/result/result.dart';
import '../entities/user_entity.dart';

/// Contract for authentication operations in the domain layer.
abstract interface class AuthRepository {
  Future<Result<UserEntity>> login({
    required String email,
    required String password,
  });
}
