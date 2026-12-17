import '../../domain/failures/auth_failure.dart';

abstract final class AuthFailureMapper {
  static AuthFailure fromCode(String code) {
    final failureCode = switch (code) {
      'invalid-credential' ||
      'invalid-login-credentials' ||
      'user-not-found' ||
      'wrong-password' =>
        AuthFailureCode.invalidCredentials,
      'email-already-in-use' => AuthFailureCode.emailInUse,
      'weak-password' ||
      'password-does-not-meet-requirements' =>
        AuthFailureCode.weakPassword,
      'invalid-email' => AuthFailureCode.invalidEmail,
      'expired-action-code' ||
      'invalid-action-code' =>
        AuthFailureCode.invalidResetLink,
      'network-request-failed' || 'unavailable' => AuthFailureCode.network,
      'too-many-requests' => AuthFailureCode.tooManyRequests,
      _ => AuthFailureCode.unknown,
    };

    return AuthFailure(failureCode);
  }
}
