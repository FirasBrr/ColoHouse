import 'package:email_validator/email_validator.dart';
import '../../../../l10n/app_localizations.dart';

/// Form validators shared by the login, register and reset-password forms (messages in the app language).
class AuthValidators {
  static String? email(AppLocalizations l10n, String? v) {
    if (v == null || v.trim().isEmpty) return l10n.validationEmailRequired;
    if (!EmailValidator.validate(v.trim())) return l10n.validationEmailInvalid;
    return null;
  }

  static String? name(AppLocalizations l10n, String? v, String field) {
    if (v == null || v.trim().isEmpty) return l10n.validationFieldRequired(field);
    if (v.trim().length > 50) return l10n.validationFieldTooLong(field);
    return null;
  }

  // Sign-up rule: at least 8 characters with a letter and a digit
  static bool meetsPasswordRule(String v) =>
      v.length >= 8 && RegExp(r'[A-Za-z]').hasMatch(v) && RegExp(r'[0-9]').hasMatch(v);

  static String? newPassword(AppLocalizations l10n, String? v) {
    if (v == null || v.isEmpty) return l10n.validationPasswordRequired;
    if (v.length < 8) return l10n.validationPasswordLength;
    if (!RegExp(r'[A-Za-z]').hasMatch(v)) return l10n.validationPasswordLetter;
    if (!RegExp(r'[0-9]').hasMatch(v)) return l10n.validationPasswordDigit;
    return null;
  }
}
