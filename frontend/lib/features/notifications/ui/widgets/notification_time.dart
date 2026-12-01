import 'package:intl/intl.dart';
import '../../../../l10n/app_localizations.dart';

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// "just now", "5 min ago", "2 h ago", "yesterday", or a date ("Nov 12", "Nov 12, 2025").
String notificationTimeAgo(AppLocalizations l10n, DateTime time, {DateTime? now}) {
  now ??= DateTime.now();
  final diff = now.difference(time);
  if (diff.inMinutes < 1) return l10n.notifJustNow;
  if (diff.inMinutes < 60) return l10n.notifMinutesAgo(diff.inMinutes);
  if (isSameDay(time, now)) return l10n.notifHoursAgo(diff.inHours);
  if (isSameDay(time, DateTime(now.year, now.month, now.day - 1))) return l10n.notifYesterday;
  final locale = l10n.localeName;
  return time.year == now.year ? DateFormat.MMMd(locale).format(time) : DateFormat.yMMMd(locale).format(time);
}
