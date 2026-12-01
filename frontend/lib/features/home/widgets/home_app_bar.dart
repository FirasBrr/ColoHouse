import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/ui/widgets/notification_bell.dart';

class HomeAppBar extends ConsumerWidget {
  final dynamic user;

  const HomeAppBar({super.key, this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 20, 12),
      decoration: BoxDecoration(
        color: context.colors.surfaceLowest,
        border: Border(
          bottom: BorderSide(
            color: context.colors.outlineVariant.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          const DrawerMenuButton(),
          const SizedBox(width: 4),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.primary,
            ),
            child: const Icon(Icons.home, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          Text(
            'Colohouse',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: context.colors.primary,
              letterSpacing: -0.3,
            ),
          ),
          const Spacer(),
          
          // --- DARK MODE TOGGLE BUTTON ---
          IconButton(
            tooltip: isDark ? l10n.themeSwitchToLight : l10n.themeSwitchToDark,
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: context.colors.onSurfaceVariant,
            ),
            onPressed: () {
              ref.read(themeProvider.notifier).toggleTheme();
            },
          ),

          // Notification bell with the unread badge
          const NotificationBell(),
        ],
      ),
    );
  }
}