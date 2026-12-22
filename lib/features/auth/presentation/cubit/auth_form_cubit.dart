import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/failures/auth_failure.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_form_state.dart';

class AuthFormCubit extends Cubit<AuthFormState> {
  AuthFormCubit(this._repository) : super(const AuthFormState());

  final AuthRepository _repository;

  Future<void> signIn({required String email, required String password}) {
    return _run(() => _repository.signIn(email: email, password: password));
  }

  Future<void> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) {
    return _run(
      () => _repository.signUp(
        name: name,
        phone: phone,
        email: email,
        password: password,
      ),
    );
  }

  Future<void> sendPasswordReset(String email) {
    return _run(() => _repository.sendPasswordReset(email));
  }

  Future<void> confirmPasswordReset({
    required String code,
    required String newPassword,
  }) {
    return _run(
      () => _repository.confirmPasswordReset(
        code: code,
        newPassword: newPassword,
      ),
    );
  }

  Future<void> _run(Future<void> Function() action) async {
    _emit(const AuthFormState(status: AuthFormStatus.submitting));

    try {
      await action();
      _emit(const AuthFormState(status: AuthFormStatus.success));
    } on AuthFailure catch (failure) {
      _emit(AuthFormState(status: AuthFormStatus.failure, error: failure.code));
    } catch (_) {
      _emit(const AuthFormState(
        status: AuthFormStatus.failure,
        error: AuthFailureCode.unknown,
      ));
    }
  }

  void _emit(AuthFormState state) {
    if (!isClosed) emit(state);
  }
}
