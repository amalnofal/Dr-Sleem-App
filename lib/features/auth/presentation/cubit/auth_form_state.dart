import '../../domain/failures/auth_failure.dart';

enum AuthFormStatus { idle, submitting, success, failure }

class AuthFormState {
  const AuthFormState({this.status = AuthFormStatus.idle, this.error});

  final AuthFormStatus status;
  final AuthFailureCode? error;
}
