import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// "──── or ────" separator between the email form and the Google button.
class OrDivider extends StatelessWidget {
  final String? label;
  const OrDivider({super.key, this.label});

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(color: context.colors.outlineVariant, thickness: 1),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label ?? AppLocalizations.of(context).authOr,
            style: TextStyle(
                fontSize: 12, color: context.colors.onSurfaceVariant),
          ),
        ),
        line,
      ],
    );
  }
}
