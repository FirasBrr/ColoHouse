import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/ads/banner_ad_view.dart';
import '../../core/errors/auth_exception.dart';
import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../auth/providers/auth_provider.dart';
import '../housing/ui/widgets/listing_card.dart'; // Import the real card
import '../matching/ui/widgets/top_matches_preview.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/placeholder_card.dart';
import 'widgets/quick_actions_row.dart';
import 'widgets/section_header.dart';
import 'widgets/verification_banner.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authProvider).user;
    
    // Fetch the latest listings
    final latestListingsAsync = ref.watch(listingsProvider(''));

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          HomeAppBar(user: user),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: [
                // Greeting
                Text(
                  _greeting(l10n, user?.firstName),
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: context.colors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.homeSubtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.colors.outline,
                  ),
                ),
                const SizedBox(height: 20),

                // Search bar
                const HomeSearchBar(),
                const SizedBox(height: 16),

                // Verification banner
                if (user != null && !user.isVerified) ...[
                  VerificationBanner(
                    onTap: () => context.push('/profile/edit'),
                  ),
                  const SizedBox(height: 20),
                ],

                // Quick actions
                const QuickActionsRow(),
                const SizedBox(height: 24),

                // Real Recommended Listings
                SectionHeader(
                  title: l10n.homeRecentListings,
                  onSeeAll: () => context.go('/search'), // Go to Search tab
                ),
                const SizedBox(height: 12),
                
                latestListingsAsync.when(
                  loading: () => const SizedBox(
                    height: 220,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (e, _) => Text(e is AuthException ? e.message : l10n.homeListingsLoadError),
                  data: (listings) {
                    if (listings.isEmpty) {
                      return PlaceholderCard(
                        icon: Icons.home_work_outlined,
                        title: l10n.homeNoListingsTitle,
                        subtitle: l10n.homeNoListingsSubtitle,
                        height: 180,
                      );
                    }
                    
                    // Show only the first 5 listings on the home screen
                    final displayListings = listings.take(5).toList();
                    
                    return SizedBox(
                      height: 440, // Fixed height for horizontal list
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        // Let cards scroll to the screen edges instead of being cut 20px early (shadows too)
                        clipBehavior: Clip.none,
                        itemCount: displayListings.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final listing = displayListings[index];
                          return SizedBox(
                            width: 330, // Width of each card
                            child: ListingCard(
                              listing: listing,
                              onTap: () => context.push('/listing/${listing.id}'),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 24),

                // Google test banner (course requirement: test ads only)
                const BannerAdView(padding: EdgeInsets.only(bottom: 24)),

                // Potential roommates: the 3 best matches
                SectionHeader(
                  title: l10n.homePotentialRoommates,
                  onSeeAll: () => context.push('/roommates'),
                ),
                const SizedBox(height: 12),
                const TopMatchesPreview(),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _greeting(AppLocalizations l10n, String? name) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? l10n.homeGreetingMorning
        : hour < 18
            ? l10n.homeGreetingAfternoon
            : l10n.homeGreetingEvening;
    return name == null || name.isEmpty
        ? '$greeting 👋'
        : '${l10n.homeGreetingWithName(greeting, name)} 👋';
  }
}