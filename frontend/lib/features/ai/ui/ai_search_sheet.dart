import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../data/ai_api.dart';
import '../providers/ai_providers.dart';

/// Bottom sheet: the student describes the room in their own words, the backend (Gemini) turns it
/// into search filters. Returns null if the sheet is closed.
Future<AiSearchResult?> showAiSearchSheet(BuildContext context, {String initialText = ''}) {
  return showModalBottomSheet<AiSearchResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _AiSearchSheet(initialText: initialText),
  );
}

class _AiSearchSheet extends ConsumerStatefulWidget {
  final String initialText;
  const _AiSearchSheet({required this.initialText});

  @override
  ConsumerState<_AiSearchSheet> createState() => _AiSearchSheetState();
}

class _AiSearchSheetState extends ConsumerState<_AiSearchSheet> {
  late final _controller = TextEditingController(text: widget.initialText);
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final query = _controller.text.trim();
    if (query.isEmpty || _loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await ref.read(aiApiProvider).search(query);
      if (mounted) Navigator.of(context).pop(result);
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final examples = [l10n.aiSearchExample1, l10n.aiSearchExample2, l10n.aiSearchExample3];

    return Padding(
      // Stays above the keyboard
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(Icons.auto_awesome, color: context.colors.primary),
                  const SizedBox(width: 8),
                  Text(
                    l10n.aiSearchTitle,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.colors.onSurface),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(l10n.aiSearchSubtitle, style: TextStyle(fontSize: 13, color: context.colors.outline)),
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                autofocus: widget.initialText.isEmpty,
                enabled: !_loading,
                minLines: 2,
                maxLines: 4,
                maxLength: 300,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  hintText: l10n.aiSearchHint,
                  border: const OutlineInputBorder(),
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final example in examples)
                    ActionChip(
                      label: Text(example, style: const TextStyle(fontSize: 12)),
                      onPressed: _loading ? null : () => _controller.text = example,
                    ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                child: _error == null
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Text(_error!, style: TextStyle(color: context.colors.error)),
                      ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _loading ? null : _search,
                icon: _loading
                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.auto_awesome, size: 18),
                label: Text(_loading ? l10n.aiSearchLoading : l10n.aiSearchButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
