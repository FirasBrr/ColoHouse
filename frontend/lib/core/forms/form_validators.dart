import '../../l10n/app_localizations.dart';

/// Validators of the listing and preferences forms, same limits as the Django models.
class FormValidators {
  static String? requiredText(AppLocalizations l10n, String? v, {int min = 1, required int max}) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return l10n.validationRequired;
    if (text.length < min) return l10n.validationMinChars(min);
    if (text.length > max) return l10n.validationMaxChars(max);
    return null;
  }

  static String? optionalText(AppLocalizations l10n, String? v, {required int max}) {
    if ((v?.trim().length ?? 0) > max) return l10n.validationMaxChars(max);
    return null;
  }

  /// Whole amount in TND. [required] false accepts an empty field.
  static String? amount(AppLocalizations l10n, String? v, {bool required = true, int min = 1, int max = 100000}) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return required ? l10n.validationRequired : null;
    final value = int.tryParse(text);
    if (value == null) return l10n.validationWholeNumber;
    if (value < min) return l10n.validationMinValue(min);
    if (value > max) return l10n.validationMaxValue(max);
    return null;
  }

  /// Optional distance in km ("3.5" or "3,5").
  static String? distanceKm(AppLocalizations l10n, String? v) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return null;
    final value = parseDecimal(text);
    if (value == null) return l10n.validationDecimal;
    if (value <= 0) return l10n.validationMoreThanZero;
    if (value > 100) return l10n.validationMaxKm(100);
    return null;
  }

  static double? parseDecimal(String text) => double.tryParse(text.trim().replaceAll(',', '.'));
}
