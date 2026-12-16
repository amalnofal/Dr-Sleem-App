enum PasswordRule { minLength, hasLetter, hasNumber }

abstract final class PasswordPolicy {
  static const minLength = 8;

  static final _letter = RegExp(r'\p{L}', unicode: true);
  static final _number = RegExp(r'\p{Nd}', unicode: true);

  static bool isSatisfied(PasswordRule rule, String password) {
    return switch (rule) {
      PasswordRule.minLength => password.length >= minLength,
      PasswordRule.hasLetter => _letter.hasMatch(password),
      PasswordRule.hasNumber => _number.hasMatch(password),
    };
  }

  static bool isValid(String password) {
    return PasswordRule.values.every((rule) => isSatisfied(rule, password));
  }
}
