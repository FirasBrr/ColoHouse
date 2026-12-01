import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';

class VerificationBanner extends StatelessWidget {
  final VoidCallback onTap;

  const VerificationBanner({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.tertiaryFixed.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: context.colors.tertiaryFixed,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: context.colors.tertiaryFixed,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.info_outline,
                size: 17, color: context.colors.tertiary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.homeVerificationMessage,
              style: TextStyle(
                fontSize: 12,
                height: 1.3,
                color: context.colors.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: onTap,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: const Size(0, 32),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.homeVerificationFix,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.arrow_forward, size: 13),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
