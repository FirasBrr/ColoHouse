import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/ai_api.dart';
import '../providers/ai_providers.dart';

/// "Explain with AI" button that opens into the explanation written by Gemini.
/// Loaded only on tap: each explanation is an API call (cached by the backend).
class AiExplanationCard extends ConsumerStatefulWidget {
  final int userId;
  const AiExplanationCard({super.key, required this.userId});

  @override
  ConsumerState<AiExplanationCard> createState() => _AiExplanationCardState();
}

class _AiExplanationCardState extends ConsumerState<AiExplanationCard> {
  Future<MatchExplanation>? _future;

  void _load() {
    final future = ref.read(aiApiProvider).explainMatch(widget.userId);
    setState(() {
      _future = future;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      alignment: AlignmentDirectional.topCenter,
      child: _future == null
          ? SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: Text(l10n.aiExplainButton),
              ),
            )
          : FutureBuilder<MatchExplanation>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return _Card(
                    child: Row(
                      children: [
                        const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                        const SizedBox(width: 12),
                        Expanded(child: Text(l10n.aiExplainLoading)),
                      ],
                    ),
                  );
                }
                if (snapshot.hasError) {
                  final error = snapshot.error;
                  return _Card(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            error is AuthException ? error.message : l10n.commonError,
                            style: TextStyle(color: context.colors.error),
                          ),
                        ),
                        TextButton(onPressed: _load, child: Text(l10n.commonRetry)),
                      ],
                    ),
                  );
                }
                final explanation = snapshot.data!;
                return _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.auto_awesome, size: 16, color: context.colors.primary),
                          const SizedBox(width: 6),
                          Text(
                            explanation.byAi ? l10n.aiExplainTitle : l10n.aiExplainFallbackTitle,
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: context.colors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        explanation.text,
                        style: TextStyle(fontSize: 14, height: 1.45, color: context.colors.onSurface),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.aiExplainDisclaimer,
                        style: TextStyle(fontSize: 11, color: context.colors.outline),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.primary.withValues(alpha: 0.25)),
      ),
      child: child,
    );
  }
}
