import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/failures/auth_failure.dart';

extension AuthFailureMessage on AuthFailureCode {
  String message(AppLocalizations t) {
    return switch (this) {
      AuthFailureCode.invalidCredentials => t.errorInvalidCredentials,
      AuthFailureCode.emailInUse => t.errorEmailInUse,
      AuthFailureCode.weakPassword => t.errorWeakPassword,
      AuthFailureCode.invalidEmail => t.invalidEmail,
      AuthFailureCode.invalidResetLink => t.errorInvalidResetLink,
      AuthFailureCode.network => t.errorNetwork,
      AuthFailureCode.tooManyRequests => t.errorTooManyRequests,
      AuthFailureCode.unknown => t.errorUnknown,
    };
  }
}
