import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_dio/core/result/result.dart';
import 'package:login_dio/features/auth/data/models/login_request_model.dart';
import 'package:login_dio/features/auth/domain/entities/user_entity.dart';
import 'package:login_dio/features/auth/presentation/cubit/login_state.dart';

typedef LoginHandler = Future<Result<UserEntity>> Function(
  LoginRequestModel request,
);

class LoginCubit extends Cubit<LoginState> {
  final LoginHandler? onLogin;

  LoginCubit({this.onLogin}) : super(const LoginInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const LoginLoading());

    final request = LoginRequestModel(
      email: email.trim(),
      password: password,
    );

    final handler = onLogin;
    if (handler == null) {
      await Future<void>.delayed(const Duration(milliseconds: 600));
      if (isClosed) return;

      emit(
        LoginSuccess(
          UserEntity(
            id: '1',
            email: request.email,
            name: request.email.split('@').first,
            token: '',
          ),
        ),
      );
      return;
    }

    final result = await handler(request);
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
