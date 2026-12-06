import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:login_dio/core/result/result.dart';
import 'package:login_dio/features/auth/domain/entities/user_entity.dart';
import 'package:login_dio/features/auth/domain/usecases/login_usecase.dart';
import 'package:login_dio/features/auth/presentation/cubit/login_state.dart';

@injectable
class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;

  LoginCubit(this._loginUseCase) : super(const LoginInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const LoginLoading());

    final result = await _loginUseCase(
      LoginParams(
        email: email.trim(),
        password: password,
      ),
    );
    if (isClosed) return;

    switch (result) {
      case Success<UserEntity>(:final data):
        emit(LoginSuccess(data));
      case Error<UserEntity>(:final failure):
        emit(LoginFailure(failure.message));
    }
  }

  void reset() => emit(const LoginInitial());
}
