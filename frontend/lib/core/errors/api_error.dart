import 'dart:ui';

import 'package:dio/dio.dart';
import '../../l10n/app_localizations.dart';
import '../l10n/locale_provider.dart';

/// Turns a dio error into a message to show the user (the backend's own message when it sends one).
String apiErrorMessage(DioException e) {
  final status = e.response?.statusCode;
  final data = e.response?.data;

  if (status == 400 && data is Map) {
    for (final value in data.values) {
      if (value is List && value.isNotEmpty) return value.first.toString();
      if (value is String && value.isNotEmpty) return value;
    }
  }

  // 401 / 403 / 404 / 503 come as {"detail": "..."}
  if (data is Map && data['detail'] is String) return data['detail'] as String;

  final l10n = lookupAppLocalizations(Locale(AppLanguage.current));

  if (status == 401) return l10n.authErrorInvalidCredentials;

  if (e.type == DioExceptionType.connectionTimeout ||
      e.type == DioExceptionType.connectionError) {
    return l10n.authErrorServerUnreachable;
  }
  if (e.type == DioExceptionType.receiveTimeout) {
    return l10n.authErrorServerSlow;
  }

  return l10n.commonError;
}
