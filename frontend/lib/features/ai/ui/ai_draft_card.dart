import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/ai_api.dart';

/// Snap & Post card under the photos of "Post a listing": the button, then what the AI filled in.
class AiDraftCard extends StatelessWidget {
  final bool loading;
  final ListingDraft? draft;
  final VoidCallback onPressed;

  const AiDraftCard({super.key, required this.loading, required this.draft, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final done = draft != null && draft!.byAi && draft!.isRoom;
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      alignment: AlignmentDirectional.topCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.primary.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.colors.primary.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(done ? Icons.check_circle_rounded : Icons.auto_awesome, color: context.colors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    done ? l10n.aiDraftDone : l10n.aiDraftSubtitle,
                    style: TextStyle(fontSize: 13, height: 1.35, color: context.colors.onSurface),
                  ),
                ),
              ],
            ),
            if (done && draft!.suggestedRent != null) ...[
              const SizedBox(height: 6),
              Text(
                l10n.aiDraftRent(draft!.suggestedRent!, draft!.similarListings),
                style: TextStyle(fontSize: 12, color: context.colors.onSurfaceVariant),
              ),
            ],
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: loading ? null : onPressed,
              icon: loading
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : Icon(done ? Icons.refresh : Icons.auto_awesome, size: 18),
              label: Text(loading ? l10n.aiDraftLoading : (done ? l10n.aiDraftAgain : l10n.aiDraftButton)),
            ),
          ],
        ),
      ),
    );
  }
}
