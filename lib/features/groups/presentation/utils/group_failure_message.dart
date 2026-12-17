import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/failures/group_failure.dart';

extension GroupFailureMessage on GroupFailureCode {
  String message(AppLocalizations t) {
    return switch (this) {
      GroupFailureCode.invalidCode => t.errorInvalidGroupCode,
      GroupFailureCode.network => t.errorNetwork,
      GroupFailureCode.unknown => t.errorUnknown,
    };
  }
}
