import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../l10n/app_localizations.dart';
import '../l10n/language_picker.dart';
import '../l10n/locale_provider.dart';
import '../theme/app_colors.dart';
import '../theme/theme_provider.dart';

/// Scaffold of the tabs shell: the tabs have their own app bars, they open the drawer through it.
final mainScaffoldKey = GlobalKey<ScaffoldState>();

/// Menu button shown in the app bar of every tab.
class DrawerMenuButton extends StatelessWidget {
  final Color? color;
  const DrawerMenuButton({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: AppLocalizations.of(context).drawerOpenMenu,
      icon: Icon(Icons.menu, color: color ?? context.colors.onSurfaceVariant),
      onPressed: () => mainScaffoldKey.currentState?.openDrawer(),
    );
  }
}

/// Side menu: same tabs as the bottom bar plus the screens that have no tab.
class AppDrawer extends ConsumerWidget {
  final int currentIndex;
  final ValueChanged<int> onSelectTab;

  const AppDrawer({super.key, required this.currentIndex, required this.onSelectTab});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authProvider).user;
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;
    final language = ref.watch(localeProvider).languageCode;
    final router = GoRouter.of(context);

    void close() => mainScaffoldKey.currentState?.closeDrawer();

    void tab(int index) {
      close();
      onSelectTab(index);
    }

    void push(String location) {
      close();
      router.push(location);
    }

    // Screens nested in the profile tab: opened inside that tab, so Back returns to the profile
    void goProfile(String location) {
      close();
      router.go(location);
    }

    return Drawer(
      backgroundColor: context.colors.surfaceLowest,
      child: Column(
        children: [
          _DrawerHeader(
            name: user?.fullName ?? '',
            email: user?.email ?? '',
            picture: user?.profilePicture,
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _DrawerItem(
                  icon: Icons.home_outlined,
                  label: l10n.drawerHome,
                  selected: currentIndex == 0,
                  onTap: () => tab(0),
                ),
                _DrawerItem(
                  icon: Icons.search,
                  label: l10n.drawerSearch,
                  selected: currentIndex == 1,
                  onTap: () => tab(1),
                ),
                _DrawerItem(
                  icon: Icons.add_home_outlined,
                  label: l10n.drawerPostListing,
                  selected: currentIndex == 2,
                  onTap: () => tab(2),
                ),
                _DrawerItem(
                  icon: Icons.chat_bubble_outline,
                  label: l10n.drawerMessages,
                  selected: currentIndex == 3,
                  onTap: () => tab(3),
                ),
                _DrawerItem(
                  icon: Icons.person_outline,
                  label: l10n.drawerProfile,
                  selected: currentIndex == 4,
                  onTap: () => tab(4),
                ),
                const Divider(indent: 16, endIndent: 16),
                _DrawerItem(
                  icon: Icons.group_outlined,
                  label: l10n.drawerRoommates,
                  onTap: () => push('/roommates'),
                ),
                _DrawerItem(
                  icon: Icons.notifications_none,
                  label: l10n.drawerNotifications,
                  onTap: () => push('/notifications'),
                ),
                _DrawerItem(
                  icon: Icons.tune,
                  label: l10n.drawerPreferences,
                  onTap: () => goProfile('/profile/preferences'),
                ),
                _DrawerItem(
                  icon: Icons.settings_outlined,
                  label: l10n.drawerSettings,
                  onTap: () => goProfile('/profile/settings'),
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  visualDensity: VisualDensity.compact,
                  secondary: Icon(Icons.dark_mode_outlined, color: context.colors.onSurfaceVariant),
                  title: Text(l10n.drawerDarkMode),
                  value: isDark,
                  onChanged: (_) => ref.read(themeProvider.notifier).toggleTheme(),
                ),
                // The sheet opens over the drawer, which then shows the new language right away
                _DrawerItem(
                  icon: Icons.translate,
                  label: l10n.drawerLanguage,
                  trailing: Text(
                    languageName(l10n, language),
                    style: TextStyle(fontSize: 13, color: context.colors.outline),
                  ),
                  onTap: () => showLanguagePicker(context),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          SafeArea(
            top: false,
            child: _DrawerItem(
              icon: Icons.logout_outlined,
              label: l10n.drawerLogout,
              color: context.colors.error,
              onTap: () {
                final auth = ref.read(authProvider.notifier);
                close();
                auth.logout();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerHeader extends StatelessWidget {
  final String name;
  final String email;
  final String? picture;

  const _DrawerHeader({required this.name, required this.email, this.picture});

  @override
  Widget build(BuildContext context) {
    final initial = (name.isNotEmpty ? name : email).characters.firstOrNull?.toUpperCase() ?? '?';
    final fallback = Center(
      child: Text(initial, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: context.colors.primary)),
    );

    return Container(
      width: double.infinity,
      color: context.colors.primary,
      padding: EdgeInsetsDirectional.fromSTEB(20, MediaQuery.paddingOf(context).top + 16, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
            child: ClipOval(
              child: picture != null && picture!.isNotEmpty
                  ? Image.network(picture!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => fallback)
                  : fallback,
            ),
          ),
          const SizedBox(height: 10),
          if (name.isNotEmpty)
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white),
            ),
          Text(
            email,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.8)),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  final Color? color;
  final Widget? trailing;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.color,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final itemColor = color ?? (selected ? context.colors.primary : context.colors.onSurface);
    return ListTile(
      visualDensity: VisualDensity.compact,
      leading: Icon(icon, color: color ?? (selected ? context.colors.primary : context.colors.onSurfaceVariant)),
      title: Text(
        label,
        style: TextStyle(fontWeight: selected ? FontWeight.w700 : FontWeight.w500, color: itemColor),
      ),
      trailing: trailing,
      selected: selected,
      selectedTileColor: context.colors.primary.withValues(alpha: 0.08),
      onTap: onTap,
    );
  }
}
