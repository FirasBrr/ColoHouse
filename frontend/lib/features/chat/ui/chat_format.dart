import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/public_user.dart';

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Name shown in the chat (an account may have no name yet).
String chatName(AppLocalizations l10n, PublicUser user) => user.fullName.isEmpty ? l10n.chatMember : user.fullName;

/// "14:05" (or "2:05 PM", following the phone settings).
String messageTime(BuildContext context, DateTime date) {
  return MaterialLocalizations.of(context).formatTimeOfDay(
    TimeOfDay.fromDateTime(date),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );
}

/// Day separator: "Today", "Yesterday", "Mon, Nov 24", "Nov 24, 2025".
String dayLabel(BuildContext context, DateTime date) {
  final l10n = AppLocalizations.of(context);
  final now = DateTime.now();
  if (isSameDay(date, now)) return l10n.chatToday;
  if (isSameDay(date, now.subtract(const Duration(days: 1)))) return l10n.chatYesterday;
  final loc = MaterialLocalizations.of(context);
  return date.year == now.year ? loc.formatMediumDate(date) : loc.formatShortDate(date);
}

/// Chat list: "now", "5 min", "3 h", "Yesterday", "Nov 20".
String relativeTime(BuildContext context, DateTime date) {
  final l10n = AppLocalizations.of(context);
  final now = DateTime.now();
  final diff = now.difference(date);
  if (diff.inMinutes < 1) return l10n.chatTimeNow;
  if (diff.inMinutes < 60) return l10n.chatTimeMinutes(diff.inMinutes);
  if (isSameDay(date, now)) return l10n.chatTimeHours(diff.inHours);
  if (isSameDay(date, now.subtract(const Duration(days: 1)))) return l10n.chatYesterday;
  final loc = MaterialLocalizations.of(context);
  return date.year == now.year ? loc.formatShortMonthDay(date) : loc.formatShortDate(date);
}

/// Label of a housing request status (pending, accepted, declined, cancelled, completed).
String requestStatusLabel(AppLocalizations l10n, String status) {
  return switch (status) {
    'pending' => l10n.chatStatusPending,
    'accepted' => l10n.chatStatusAccepted,
    'declined' => l10n.chatStatusDeclined,
    'cancelled' => l10n.chatStatusCancelled,
    'completed' => l10n.chatStatusCompleted,
    _ => status,
  };
}
