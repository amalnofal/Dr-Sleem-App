import 'dart:math';

abstract final class JoinCode {
  static const length = 6;
  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  static final _random = Random.secure();

  static String generate() {
    return List.generate(
      length,
      (_) => _alphabet[_random.nextInt(_alphabet.length)],
    ).join();
  }

  static String? normalize(String input) {
    final code = input.trim().toUpperCase();
    final isValid =
        code.length == length && code.split('').every(_alphabet.contains);
    return isValid ? code : null;
  }
}
