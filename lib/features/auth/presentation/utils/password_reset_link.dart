abstract final class PasswordResetLink {
  static String? codeFrom(Uri uri) {
    if (uri.queryParameters['mode'] != 'resetPassword') return null;

    final code = uri.queryParameters['oobCode'];
    return (code == null || code.isEmpty) ? null : code;
  }
}
