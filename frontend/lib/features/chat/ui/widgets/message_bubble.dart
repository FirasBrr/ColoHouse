import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/conversation.dart';
import '../chat_format.dart';

/// One message: mine at the end side (primary), theirs at the start side. Long press copies the text.
class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMine;
  // My latest message the other person has read
  final bool showRead;

  const MessageBubble({super.key, required this.message, required this.isMine, this.showRead = false});

  void _copy(BuildContext context) {
    Clipboard.setData(ClipboardData(text: message.text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).chatMessageCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    // sent_at is null until Firestore sets the server time
    final pending = message.sentAt == null;
    const corner = Radius.circular(18);
    const tail = Radius.circular(4);
    final metaStyle = TextStyle(fontSize: 11, color: colors.outline);

    return AnimatedOpacity(
      opacity: pending ? 0.6 : 1,
      duration: const Duration(milliseconds: 250),
      child: Align(
        alignment: isMine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
          child: Column(
            crossAxisAlignment: isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onLongPress: () => _copy(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: isMine ? colors.primary : colors.surfaceLow,
                    border: isMine ? null : Border.all(color: colors.outlineVariant.withValues(alpha: 0.5)),
                    borderRadius: BorderRadiusDirectional.only(
                      topStart: corner,
                      topEnd: corner,
                      bottomStart: isMine ? corner : tail,
                      bottomEnd: isMine ? tail : corner,
                    ),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.35,
                      color: isMine ? Colors.white : colors.onSurface,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (pending) ...[
                      Icon(Icons.schedule, size: 12, color: colors.outline),
                      const SizedBox(width: 4),
                      Text(l10n.chatSending, style: metaStyle),
                    ] else
                      Text(messageTime(context, message.sentAt!), style: metaStyle),
                    if (showRead && !pending) ...[
                      const SizedBox(width: 4),
                      Icon(Icons.done_all, size: 14, color: colors.primary),
                      const SizedBox(width: 2),
                      Text(l10n.chatRead, style: metaStyle.copyWith(color: colors.primary)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Today", "Yesterday", "Mon, Nov 24" between the messages of different days.
class DaySeparator extends StatelessWidget {
  final String label;

  const DaySeparator({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 4),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: context.colors.surfaceLow,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.colors.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}
