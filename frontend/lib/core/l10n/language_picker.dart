import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import 'locale_provider.dart';

/// Name of a language, written in that language (the same in every app language).
String languageName(AppLocalizations l10n, String code) => switch (code) {
      'fr' => l10n.languageFrench,
      'ar' => l10n.languageArabic,
      _ => l10n.languageEnglish,
    };

/// Changes the app language and tells the backend, so push notifications use it too.
/// Uses the app's container: the widget that opened the picker may be gone when this runs.
Future<void> changeAppLanguage(ProviderContainer container, String code) async {
  await container.read(localeProvider.notifier).setLanguage(code);
  if (container.read(authProvider).status != AuthStatus.authenticated) return;
  try {
    await container.read(authRepoProvider).updateProfile({'language': code});
    await container.read(authProvider.notifier).refreshUser();
  } catch (_) {
    // Offline: the app is already translated, the backend gets it at the next login
  }
}

/// Bottom sheet with the three languages (used by the drawer and the settings screen).
Future<void> showLanguagePicker(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  final container = ProviderScope.containerOf(context, listen: false);
  final current = container.read(localeProvider).languageCode;
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 8),
            child: Text(
              l10n.languageTitle,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: sheetContext.colors.onSurface),
            ),
          ),
          for (final code in supportedLanguageCodes)
            ListTile(
              contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 24),
              leading: Icon(
                code == current ? Icons.radio_button_checked : Icons.radio_button_off,
                color: code == current ? sheetContext.colors.primary : sheetContext.colors.outline,
              ),
              title: Text(languageName(l10n, code)),
              onTap: () {
                Navigator.of(sheetContext).pop();
                changeAppLanguage(container, code);
              },
            ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
