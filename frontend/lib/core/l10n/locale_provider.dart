import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Languages of the app (same codes as the backend's User.language).
const supportedLanguageCodes = ['en', 'fr', 'ar'];

/// The language the app is shown in, for code that has no BuildContext
/// (the API's Accept-Language header, the language of the push texts).
class AppLanguage {
  static String current = deviceLanguage();

  static String deviceLanguage() {
    final code = PlatformDispatcher.instance.locale.languageCode;
    return supportedLanguageCodes.contains(code) ? code : 'en';
  }
}

/// Language chosen in the app, saved like the theme (kept after logging out and reopening the app).
class LocaleNotifier extends StateNotifier<Locale> {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  static const _kLanguage = 'app_language';

  LocaleNotifier() : super(Locale(AppLanguage.current));

  /// Called once in main() before runApp, so the first screen is already in the right language.
  static Future<void> loadSaved() async {
    try {
      final saved = await _storage.read(key: _kLanguage);
      if (saved != null && supportedLanguageCodes.contains(saved)) AppLanguage.current = saved;
    } catch (_) {}
  }

  Future<void> setLanguage(String code) async {
    if (!supportedLanguageCodes.contains(code) || code == state.languageCode) return;
    AppLanguage.current = code;
    state = Locale(code);
    await _storage.write(key: _kLanguage, value: code);
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) => LocaleNotifier());
