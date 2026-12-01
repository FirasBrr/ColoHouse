import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authProvider).user;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(
        title: Text(l10n.profileMyProfile),
        leading: const DrawerMenuButton(),
        actions: [
          // Edit Profile Button
          IconButton(
            tooltip: l10n.profileEditProfile,
            icon: Icon(Icons.edit_outlined, color: context.colors.primary),
            onPressed: () => context.push('/profile/edit'),
          ),
          // Log out Button
          IconButton(
            tooltip: l10n.drawerLogout,
            icon: Icon(Icons.logout_outlined, color: context.colors.primary),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          color: context.colors.primary,
          onRefresh: () async {
            await ref.read(authProvider.notifier).refreshUser();
            ref.invalidate(myListingsProvider);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              // ===== Header =====
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.colors.secondaryContainer
                                .withValues(alpha: 0.4),
                            border: Border.all(
                              color: context.colors.primary
                                  .withValues(alpha: 0.25),
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: user.profilePicture != null &&
                                    user.profilePicture!.isNotEmpty
                                ? Image.network(
                                    user.profilePicture!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) =>
                                        _avatarFallback(context),
                                  )
                                : _avatarFallback(context),
                          ),
                        ),
                        if (user.isVerified)
                          PositionedDirectional(
                            bottom: 0,
                            end: 0,
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colors.primary,
                                border: Border.all(
                                    color: context.colors.surface, width: 2),
                              ),
                              child: const Icon(Icons.check,
                                  size: 16, color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      user.fullName.isEmpty ? l10n.profileYourName : user.fullName,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: context.colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: TextStyle(
                          fontSize: 14, color: context.colors.outline),
                    ),
                    const SizedBox(height: 10),
                    user.isVerified
                        ? _VerifiedPill()
                        : _UnverifiedPill(
                            onTap: () => context.push('/profile/edit'),
                          ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // ===== Personal Info =====
              _SectionCard(
                title: l10n.profilePersonalInfo,
                icon: Icons.badge_outlined,
                rows: [
                  _InfoRow(l10n.profilePhone, user.phone),
                  _InfoRow(l10n.profileBio, user.bio),
                ],
              ),
              const SizedBox(height: 16),

              // ===== Background =====
              _SectionCard(
                title: l10n.profileBackground,
                icon: Icons.school_outlined,
                rows: [
                  _InfoRow(l10n.profileInstitution, user.institution),
                  _InfoRow(l10n.profileOccupation, user.occupation),
                  _InfoRow(l10n.profileCity, user.city?.name ?? ''),
                ],
              ),
              const SizedBox(height: 24),

              // ===== My Listings =====
              Consumer(
                builder: (context, ref, _) {
                  final myListings = ref.watch(myListingsProvider);
                  return myListings.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Text(l10n.profileErrorDetail('$e')),
                    data: (listings) {
                      if (listings.isEmpty) return const SizedBox.shrink();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l10n.profileMyListings, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          ...listings.map((l) => ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              width: 50, height: 50,
                              decoration: BoxDecoration(color: context.colors.surfaceLow, borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.home),
                            ),
                            title: Text(l.title),
                            subtitle: Text(
                              _statusLabel(l10n, l.status).toUpperCase(),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: l.status == 'active' 
                                    ? Colors.green 
                                    : l.status == 'paused' 
                                        ? Colors.orange 
                                        : Colors.red, // Closed = Red
                              ),
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => context.push('/listing/${l.id}'),
                          )),
                          const Divider(height: 32),
                        ],
                      );
                    },
                  );
                },
              ),

              // ===== Actions =====
              _ActionButton(
                icon: Icons.tune,
                label: l10n.drawerPreferences,
                onTap: () => context.push('/profile/preferences'),
              ),
              const SizedBox(height: 12),
              _ActionButton(
                icon: Icons.settings_outlined,
                label: l10n.profileSettingsPrivacy,
                onTap: () => context.push('/profile/settings'),
              ),
              const SizedBox(height: 24),

              // ===== Logout =====
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () => ref.read(authProvider.notifier).logout(),
                  icon: const Icon(Icons.logout_outlined, size: 18),
                  label: Text(l10n.drawerLogout),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: context.colors.primary,
                    side: BorderSide(color: context.colors.primary, width: 2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(l10n.profileFooterTagline, style: TextStyle(fontSize: 11, color: context.colors.outline)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarFallback(BuildContext context) {
    return Center(child: Icon(Icons.person, size: 48, color: context.colors.outline));
  }

  String _statusLabel(AppLocalizations l10n, String status) => switch (status) {
        'active' => l10n.profileListingActive,
        'paused' => l10n.profileListingPaused,
        'closed' => l10n.profileListingClosed,
        _ => status,
      };
}

// ---------- Verification pills ----------
class _VerifiedPill extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(color: context.colors.secondaryContainer.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, size: 14, color: context.colors.primaryDark),
          const SizedBox(width: 6),
          Text(AppLocalizations.of(context).profileVerified, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.colors.primaryDark)),
        ],
      ),
    );
  }
}

class _UnverifiedPill extends StatelessWidget {
  final VoidCallback onTap;
  const _UnverifiedPill({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(color: context.colors.tertiaryFixed.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(999)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, size: 14, color: context.colors.tertiary),
            const SizedBox(width: 6),
            Text(AppLocalizations.of(context).profileNotVerified, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: context.colors.tertiary)),
            const SizedBox(width: 4),
            Icon(Icons.chevron_right, size: 14, color: context.colors.tertiary),
          ],
        ),
      ),
    );
  }
}

// ---------- Section card ----------
class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<_InfoRow> rows;

  const _SectionCard({required this.title, required this.icon, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: context.colors.primary),
              const SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.colors.primary)),
            ],
          ),
          const SizedBox(height: 12),
          ...rows,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final display = value.trim().isEmpty ? AppLocalizations.of(context).profileNotSet : value;
    final isEmpty = value.trim().isEmpty;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: TextStyle(fontSize: 13, color: context.colors.onSurfaceVariant))),
          Expanded(
            child: Text(
              display,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isEmpty ? FontWeight.w400 : FontWeight.w500,
                color: isEmpty ? context.colors.outline : context.colors.onSurface,
                fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Action row button ----------
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surfaceLowest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: context.colors.surfaceLow, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 20, color: context.colors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: context.colors.onSurface))),
              Icon(Icons.chevron_right, color: context.colors.outline),
            ],
          ),
        ),
      ),
    );
  }
}