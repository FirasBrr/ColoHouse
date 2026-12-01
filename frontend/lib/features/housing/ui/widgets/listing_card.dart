import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/listing.dart';

// Label of the API room type, the raw value if it is unknown
String _roomTypeLabel(AppLocalizations l10n, String type) => switch (type) {
      'private' => l10n.homeRoomPrivate,
      'shared' => l10n.homeRoomShared,
      'studio' => l10n.homeRoomStudio,
      _ => type,
    };

// The API date (yyyy-MM-dd) in the app language, as is if it can't be parsed
String _formatDate(BuildContext context, String value) {
  final date = DateTime.tryParse(value);
  if (date == null) return value;
  return DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(date);
}

class ListingCard extends StatefulWidget {
  final HousingListing listing;
  final VoidCallback onTap;

  const ListingCard({super.key, required this.listing, required this.onTap});

  @override
  State<ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<ListingCard> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final listing = widget.listing;
    String imageUrl = listing.photos.isNotEmpty
        ? listing.photos.first.image
        : 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=500';

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surfaceLowest,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    imageUrl,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 200,
                      color: context.colors.surfaceLow,
                      child: Icon(Icons.home, size: 40, color: context.colors.outline),
                    ),
                  ),
                ),
                // Favorite Button
                PositionedDirectional(
                  top: 12,
                  end: 12,
                  child: GestureDetector(
                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                    child: Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: context.colors.surfaceLowest.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 18,
                        color: _isFavorite ? Colors.red : context.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                // Availability
                PositionedDirectional(
                  bottom: 12,
                  start: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      l10n.homeCardAvailable(_formatDate(context, listing.availableFrom)),
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            
            // Details Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tags
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: context.colors.surfaceLow,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(l10n.homeCardVerifiedHost, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: context.colors.primary)),
                  ),
                  const SizedBox(height: 8),
                  
                  // Title & Location
                  Text(
                    listing.title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: context.colors.onSurface),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 14, color: context.colors.outline),
                      const SizedBox(width: 4),
                      Expanded( 
                        child: Text(
                          listing.cityName, 
                          style: TextStyle(fontSize: 13, color: context.colors.outline),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Specs Row
                  Row(
                    children: [
                      Flexible(child: _SpecBadge(icon: Icons.bed, label: _roomTypeLabel(l10n, listing.roomType))),
                      const SizedBox(width: 8),
                      Flexible(child: _SpecBadge(icon: Icons.bathtub, label: l10n.homeCardSharedBath)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  const Divider(height: 20),

                  // Price & Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(text: '${listing.rent} TND', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: context.colors.primary)),
                                TextSpan(text: ' ${l10n.homePerMonth}', style: TextStyle(fontSize: 13, color: context.colors.outline)),
                              ],
                            ),
                          ),
                          Text(l10n.homeCardUtilitiesIncluded, style: TextStyle(fontSize: 12, color: context.colors.secondary)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: context.colors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(l10n.homeCardExplore, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                            const SizedBox(width: 4),
                            const Icon(Icons.chevron_right, size: 16, color: Colors.white),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SpecBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: context.colors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: context.colors.onSurfaceVariant),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.colors.onSurfaceVariant),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}