enum PasswordRule { minLength, hasLowercase, hasNumber }

abstract final class PasswordPolicy {
  static const minLength = 8;

  static final _lowercase = RegExp(r'[a-z]');
  static final _number = RegExp(r'[0-9]');

  static bool isSatisfied(PasswordRule rule, String password) {
    return switch (rule) {
      PasswordRule.minLength => password.length >= minLength,
      PasswordRule.hasLowercase => _lowercase.hasMatch(password),
      PasswordRule.hasNumber => _number.hasMatch(password),
    };
  }

  static bool isValid(String password) {
    return PasswordRule.values.every((rule) => isSatisfied(rule, password));
  }
}
