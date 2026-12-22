abstract final class PhonePolicy {
  static final _separators = RegExp(r'[\s\-()]');
  static final _indicDigits = RegExp('[\u0660-\u0669\u06F0-\u06F9]');
  static final _mobile = RegExp(r'^01[0125][0-9]{8}$');

  static String normalize(String input) {
    var text = input.replaceAll(_separators, '').replaceAllMapped(
      _indicDigits,
      (match) {
        final code = match[0]!.codeUnitAt(0);
        return (code >= 0x06F0 ? code - 0x06F0 : code - 0x0660).toString();
      },
    );

    if (text.startsWith('+20')) {
      text = '0${text.substring(3)}';
    } else if (text.startsWith('0020')) {
      text = '0${text.substring(4)}';
    } else if (text.startsWith('201') && text.length == 12) {
      text = '0${text.substring(2)}';
    }
    return text;
  }

  static bool isValid(String input) => _mobile.hasMatch(normalize(input));
}
