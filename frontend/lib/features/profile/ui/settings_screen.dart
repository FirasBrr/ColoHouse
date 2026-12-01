import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/l10n/language_picker.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/l10n/text_spacing.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});
  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _pushEnabled = true;
  bool _notifyRequests = true;
  bool _notifyMessages = true;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authProvider).user;
    if (user != null) {
      _pushEnabled = user.pushEnabled;
      _notifyRequests = user.notifyRequests;
      _notifyMessages = user.notifyMessages;
    }
  }

  Future<void> _update(Map<String, dynamic> changes) async {
    try {
      await ref.read(authRepoProvider).updateProfile(changes);
      await ref.read(authProvider.notifier).refreshUser();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<void> _deleteAccount() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.profileDeleteAccountTitle),
        content: Text(l10n.profileDeleteAccountMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: ctx.colors.error,
              minimumSize: const Size(96, 44),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.profileDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _deleting = true);
    try {
      // Server account + Firebase user + local session; the router then redirects to /login
      await ref.read(authProvider.notifier).deleteAccount();
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(e.message),
          backgroundColor: context.colors.error,
        ));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.profileDeleteAccountError),
          backgroundColor: context.colors.error,
        ));
      }
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(title: Text(l10n.drawerSettings)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 40),
          children: [
            // ===== Appearance =====
            _SectionHeader(
              icon: Icons.palette_outlined,
              label: l10n.settingsAppearance,
              color: context.colors.primary,
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: context.colors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.translate,
                        color: context.colors.onSurfaceVariant),
                    title: Text(l10n.drawerLanguage),
                    subtitle: Text(
                      l10n.settingsLanguageSubtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Text(
                      languageName(
                          l10n, ref.watch(localeProvider).languageCode),
                      style: TextStyle(
                          fontSize: 13, color: context.colors.outline),
                    ),
                    onTap: () => showLanguagePicker(context),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    secondary: Icon(Icons.dark_mode_outlined,
                        color: context.colors.onSurfaceVariant),
                    title: Text(l10n.drawerDarkMode),
                    value: ref.watch(themeProvider) == ThemeMode.dark,
                    onChanged: (_) =>
                        ref.read(themeProvider.notifier).toggleTheme(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ===== Notifications =====
            _SectionHeader(
              icon: Icons.notifications_active_outlined,
              label: l10n.profileNotifications,
              color: context.colors.primary,
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: context.colors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(l10n.profilePushEnabled),
                    subtitle: Text(
                      l10n.profilePushEnabledSubtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    value: _pushEnabled,
                    onChanged: (v) {
                      setState(() => _pushEnabled = v);
                      _update({'push_enabled': v});
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: Text(l10n.profileNotifyRequests),
                    subtitle: Text(
                      l10n.profileNotifyRequestsSubtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    value: _notifyRequests,
                    onChanged: (v) {
                      setState(() => _notifyRequests = v);
                      _update({'notify_requests': v});
                    },
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: Text(l10n.profileNotifyMessages),
                    subtitle: Text(
                      l10n.profileNotifyMessagesSubtitle,
                      style: const TextStyle(fontSize: 12),
                    ),
                    value: _notifyMessages,
                    onChanged: (v) {
                      setState(() => _notifyMessages = v);
                      _update({'notify_messages': v});
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ===== Privacy card =====
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colors.surfaceLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: context.colors.secondaryContainer,
                    ),
                    child: Icon(Icons.verified_user,
                        size: 18, color: context.colors.primaryDark),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.profilePrivacyTitle,
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text(
                          l10n.profilePrivacyMessage,
                          style: TextStyle(
                              fontSize: 12,
                              color: context.colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),

            // ===== Danger zone =====
            _SectionHeader(
              icon: Icons.warning_amber_outlined,
              label: l10n.profileDangerZone,
              color: context.colors.error,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.colors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.profileDeleteAccount,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    l10n.profileDeleteAccountWarning,
                    style: TextStyle(
                        fontSize: 12, color: context.colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _deleting ? null : _deleteAccount,
                      icon: _deleting
                          ? SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2, color: context.colors.error),
                            )
                          : const Icon(Icons.delete_outline, size: 20),
                      label: Text(_deleting
                          ? l10n.profileDeleting
                          : l10n.profileDeleteMyAccount),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: context.colors.error,
                        side: BorderSide(color: context.colors.error),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ===== Footer =====
            Center(
              child: Column(
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.apartment,
                          size: 16, color: context.colors.outline),
                      const SizedBox(width: 6),
                      Text('Colohouse',
                          style: TextStyle(
                              fontSize: 12, color: context.colors.outline)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: letterSpacingFor(context, 1),
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}