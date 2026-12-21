import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/ads/interstitial_service.dart';
import '../../../../core/errors/auth_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../auth/providers/auth_provider.dart';
import '../models/listing.dart';
import 'widgets/photo_gallery_screen.dart';
import '../../../l10n/app_localizations.dart';

class ListingDetailsScreen extends ConsumerStatefulWidget {
  final int listingId;
  const ListingDetailsScreen({super.key, required this.listingId});

  @override
  ConsumerState<ListingDetailsScreen> createState() => _ListingDetailsScreenState();
}

class _ListingDetailsScreenState extends ConsumerState<ListingDetailsScreen> {
  bool _sendingRequest = false;
  bool _isFavorite = false;
  // Header photo carousel
  final _photoController = PageController();
  int _photoIndex = 0;

  @override
  void dispose() {
    _photoController.dispose();
    super.dispose();
  }

  void _openGallery(HousingListing listing, int index) {
    openPhotoGallery(
      context,
      urls: [for (final photo in listing.photos) photo.image],
      heroTags: [for (final photo in listing.photos) listingPhotoHeroTag(listing.id, photo.id)],
      initialIndex: index,
      // The header follows the gallery, so closing it flies back to the photo being viewed
      onPageChanged: (i) {
        if (_photoController.hasClients) _photoController.jumpToPage(i);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    // Opening a listing is a natural break: every 3rd one shows a full-screen test ad
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ref.read(interstitialProvider).onNaturalBreak();
    });
  }

  Future<void> _sendRequest(HousingListing listing) async {
    final l10n = AppLocalizations.of(context);
    final TextEditingController msgController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.listingSendApplicationTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.listingSendApplicationMessage(listing.ownerName)),
            const SizedBox(height: 12),
            TextField(
              controller: msgController,
              maxLines: 3,
              decoration: InputDecoration(hintText: l10n.listingApplicationHint, border: const OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.listingApplyNow)),
        ],
      ),
    );

    if (confirmed != true) return;
    setState(() => _sendingRequest = true);
    try {
      await ref.read(authRepoProvider).api.sendRequest(listing.id, msgController.text.trim());
      if (!mounted) return;
      // Refetch so my_request becomes the new pending request
      ref.invalidate(listingDetailsProvider(listing.id));
      ref.invalidate(sentRequestsProvider);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.listingApplicationSent)));
    } on AuthException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message), backgroundColor: context.colors.error));
    } finally {
      if (mounted) setState(() => _sendingRequest = false);
    }
  }

  Future<void> _deleteListing(HousingListing listing) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.listingDeleteTitle),
        content: Text(l10n.listingDeleteMessage),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.commonCancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: context.colors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.listingDelete)
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    try {
      await ref.read(authRepoProvider).api.deleteListing(listing.id);
      ref.invalidate(listingsProvider('')); 
      ref.invalidate(myListingsProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.listingDeleted)));
        context.pop(); 
      }
    } on AuthException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message), backgroundColor: context.colors.error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final listingAsync = ref.watch(listingDetailsProvider(widget.listingId));
    final currentUser = ref.watch(authProvider).user;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: context.colors.surface,
      body: listingAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e is AuthException ? e.message : l10n.commonError)),
        data: (listing) {
          String coverUrl = listing.photos.isNotEmpty
              ? listing.photos.first.image
              : 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800';

          // Get the rest of the photos for the gallery
          List<ListingPhoto> galleryPhotos = listing.photos.length > 1
              ? listing.photos.sublist(1)
              : [];

          bool isOwner = currentUser?.id == listing.ownerId;
          // Only a pending or accepted request blocks a new one (backend rule)
          final requestStatus = listing.myRequest?.status;
          bool hasOpenRequest = requestStatus == 'pending' || requestStatus == 'accepted';
          bool canSendRequest = !isOwner && !listing.contactVisible && !hasOpenRequest;
          // Latest request was declined / cancelled: the student can apply again
          String? previousRequestNote = canSendRequest && requestStatus != null
              ? _previousRequestNote(requestStatus)
              : null;
          // The refetch after sending still shows the old my_request, keep the button busy
          bool isSending = _sendingRequest || listingAsync.isLoading;
          // Dark mode: the bottom bar is the same color as the cards and its shadow doesn't show,
          // so it gets a thin top line (and no see-through, light text showed through it)
          final isDark = Theme.of(context).brightness == Brightness.dark;
          final barBorder = isDark ? Border(top: BorderSide(color: context.colors.outlineVariant)) : null;

          return Stack(
            children: [
              CustomScrollView(
                slivers: [
                  // 1. Hero Image
                  SliverAppBar(
                    expandedHeight: 320,
                    pinned: true,
                    // Clear over the photo, solid once collapsed so the content doesn't show through
                    backgroundColor: WidgetStateColor.resolveWith(
                      (states) => states.contains(WidgetState.scrolledUnder) ? context.colors.surface : Colors.transparent,
                    ),
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    leading: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        backgroundColor: context.colors.surfaceLowest.withValues(alpha: 0.9),
                        child: IconButton(
                          icon: Icon(Icons.arrow_back, color: context.colors.onSurface),
                          onPressed: () => context.pop(),
                        ),
                      ),
                    ),
                    actions: [
                      CircleAvatar(
                        backgroundColor: context.colors.surfaceLowest.withValues(alpha: 0.9),
                        child: IconButton(
                          icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: context.colors.primary),
                          onPressed: () => setState(() => _isFavorite = !_isFavorite),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (isOwner)
                        CircleAvatar(
                          backgroundColor: context.colors.surfaceLowest.withValues(alpha: 0.9),
                          child: PopupMenuButton<String>(
                            icon: Icon(Icons.more_vert, color: context.colors.onSurface),
                            onSelected: (value) {
                              if (value == 'edit') {
                                context.push('/listing/${listing.id}/edit', extra: listing);
                              } else if (value == 'delete') {
                                _deleteListing(listing);
                              }
                            },
                            itemBuilder: (context) => [
                              PopupMenuItem(value: 'edit', child: Text(l10n.listingEditPauseMenu)),
                              PopupMenuItem(value: 'delete', child: Text(l10n.listingDeleteMenu, style: TextStyle(color: context.colors.error))),
                            ],
                          ),
                        ),
                      const SizedBox(width: 8),
                    ],
                    flexibleSpace: FlexibleSpaceBar(
                      background: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Swipe between the photos, tap to open them full screen
                          if (listing.photos.isEmpty)
                            Image.network(coverUrl, fit: BoxFit.cover)
                          else
                            PageView.builder(
                              controller: _photoController,
                              itemCount: listing.photos.length,
                              onPageChanged: (i) => setState(() => _photoIndex = i),
                              itemBuilder: (_, i) {
                                final photo = listing.photos[i];
                                return GestureDetector(
                                  onTap: () => _openGallery(listing, i),
                                  child: Hero(
                                    tag: listingPhotoHeroTag(listing.id, photo.id),
                                    child: Image.network(
                                      photo.image,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Container(
                                        color: context.colors.surfaceLow,
                                        child: Icon(Icons.broken_image, color: context.colors.outline),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          // The shading must not catch the swipes and taps meant for the photos
                          IgnorePointer(child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withValues(alpha: 0.4),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.6),
                                ],
                                stops: const [0.0, 0.5, 1.0],
                              ),
                            ),
                          )),
                          if (listing.photos.length > 1)
                            Positioned(
                              left: 0, right: 0, bottom: 22,
                              child: IgnorePointer(child: PhotoDots(count: listing.photos.length, index: _photoIndex)),
                            ),
                          if (listing.photos.isNotEmpty)
                            PositionedDirectional(
                              bottom: 16, end: 16,
                              child: IgnorePointer(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(99)),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.photo_camera, size: 14, color: Colors.white),
                                      const SizedBox(width: 4),
                                      Text(
                                        listing.photos.length > 1
                                            ? '${_photoIndex + 1} / ${listing.photos.length}'
                                            : l10n.listingPhotoCount(listing.photos.length),
                                        style: const TextStyle(fontSize: 11, color: Colors.white),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // 2. Details Section
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title & Location Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.colors.surfaceLowest,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (listing.isVerifiedOwner) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(color: context.colors.secondaryContainer, borderRadius: BorderRadius.circular(99)),
                                    child: Text(l10n.listingVerifiedHost, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: context.colors.primaryDark)),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                                Text(listing.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, height: 1.2)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.location_on, size: 18, color: context.colors.primary),
                                    const SizedBox(width: 4),
                                    Expanded(child: Text(listing.cityName, style: TextStyle(fontSize: 14, color: context.colors.onSurfaceVariant))),
                                  ],
                                ),
                                
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(color: context.colors.surfaceLow, borderRadius: BorderRadius.circular(12)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(text: '${listing.rent} TND', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: context.colors.primary)),
                                                TextSpan(text: ' ${l10n.listingPerMonth}', style: TextStyle(fontSize: 13, color: context.colors.onSurfaceVariant)),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(l10n.listingUtilitiesIncluded, style: TextStyle(fontSize: 12, color: context.colors.primary, fontWeight: FontWeight.w500)),
                                        ],
                                      ),
                                      if (listing.deposit > 0)
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Text(l10n.listingRefundableDeposit, style: TextStyle(fontSize: 11, color: context.colors.outline)),
                                            Text('${listing.deposit} TND', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                                          ],
                                        ),
                                    ],
                                  ),
                                ),
                                
                                const SizedBox(height: 16),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    _buildSpecBadge(Icons.bedroom_parent, _roomTypeLabel(listing.roomType)),
                                    _buildSpecBadge(Icons.calendar_today, l10n.listingAvailableFrom(listing.availableFrom)),
                                    if (listing.distanceKm != null)
                                      _buildSpecBadge(Icons.explore, l10n.listingDistanceAway(listing.distanceKm!.toStringAsFixed(1))),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Description Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.colors.surfaceLowest,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.listingAboutPlace, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 8),
                                Text(listing.description, style: TextStyle(fontSize: 14, height: 1.5, color: context.colors.onSurfaceVariant)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // ===== PHOTO GALLERY SECTION (Added Back) =====
                          if (galleryPhotos.isNotEmpty) ...[
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: context.colors.surfaceLowest,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.listingPhotoGallery, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    height: 120,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: galleryPhotos.length,
                                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                                      itemBuilder: (context, index) {
                                        // Thumbnails are photos 2..n: open the gallery on the same one
                                        return GestureDetector(
                                          onTap: () => _openGallery(listing, index + 1),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12),
                                            child: Image.network(
                                              galleryPhotos[index].image,
                                              width: 160,
                                              height: 120,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) => Container(
                                                width: 160, height: 120, color: context.colors.surfaceLow,
                                                child: Icon(Icons.broken_image, color: context.colors.outline),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],

                          // House Rules Card
                          if (listing.rules.isNotEmpty) ...[
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: context.colors.surfaceLowest,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l10n.listingHouseRules, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 8),
                                  Text(listing.rules, style: TextStyle(fontSize: 14, color: context.colors.onSurfaceVariant)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],

                          // Map Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.colors.surfaceLowest,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l10n.listingNeighborhood, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 12),
                                Container(
                                  height: 160,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: context.colors.outlineVariant)),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: FlutterMap(
                                      options: MapOptions(
                                        initialCenter: LatLng(listing.latitude, listing.longitude),
                                        initialZoom: 14,
                                        interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
                                      ),
                                      children: [
                                        TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.colohouse.app'),
                                        MarkerLayer(markers: [
                                          Marker(point: LatLng(listing.latitude, listing.longitude), width: 40, height: 40, child: Icon(Icons.location_on, color: context.colors.primary, size: 40)),
                                        ]),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Host Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.colors.surfaceLowest,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: context.colors.secondaryContainer,
                                  child: Icon(Icons.person, color: context.colors.primaryDark),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(l10n.listingHostName(listing.ownerName), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                                          if (listing.isVerifiedOwner) ...[
                                            const SizedBox(width: 4),
                                            Icon(Icons.verified, size: 14, color: context.colors.primary),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (listing.contactVisible && listing.ownerPhone != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(12)),
                                    child: Text(listing.ownerPhone!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                                  ),
                              ],
                            ),
                          ),

                          // Room for the sticky bottom bar (taller when it shows the note)
                          SizedBox(height: previousRequestNote != null ? 150 : 100),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              
              // 3. Sticky Bottom Action Bar
              if (canSendRequest)
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isDark ? context.colors.surfaceLowest : context.colors.surfaceLowest.withValues(alpha: 0.95),
                      border: barBorder,
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4))],
                    ),
                    // Bottom inset only, the status bar inset made the bar ~50px too tall
                    child: SafeArea(
                      top: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (previousRequestNote != null) ...[
                            _buildPreviousRequestNote(requestStatus!, previousRequestNote),
                            const SizedBox(height: 12),
                          ],
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(text: '${listing.rent} TND', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.colors.primary)),
                                        TextSpan(text: ' ${l10n.listingPerMonthShort}', style: TextStyle(fontSize: 12, color: context.colors.onSurfaceVariant)),
                                      ],
                                    ),
                                  ),
                                  Text(l10n.listingAvailableFrom(listing.availableFrom), style: TextStyle(fontSize: 11, color: context.colors.primary, fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed: isSending ? null : () => _sendRequest(listing),
                                  icon: isSending
                                    ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                                    : Icon(previousRequestNote != null ? Icons.refresh : Icons.send, size: 18),
                                  label: Text(isSending
                                    ? l10n.listingSending
                                    : previousRequestNote != null ? l10n.listingApplyAgain : l10n.listingApplyNow),
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size.fromHeight(52),
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else if (!isOwner && listing.myRequest != null)
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: context.colors.surfaceLowest, border: barBorder, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4))]),
                    child: SafeArea(
                      top: false,
                      child: FilledButton.icon(
                        onPressed: null, 
                        icon: const Icon(Icons.check_circle_outline),
                        label: Text(_requestStatusLabel(listing.myRequest!.status), style: const TextStyle(fontWeight: FontWeight.bold)),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52), 
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                          disabledBackgroundColor: context.colors.surfaceLow,
                          disabledForegroundColor: context.colors.primary,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  String _previousRequestNote(String status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case 'declined':
        return l10n.listingPreviousRequestDeclined;
      case 'cancelled':
        return l10n.listingPreviousRequestCancelled;
      default:
        return l10n.listingPreviousRequestStatus(status);
    }
  }

  String _requestStatusLabel(String status) {
    final l10n = AppLocalizations.of(context);
    switch (status) {
      case 'pending':
        return l10n.listingRequestPending;
      case 'accepted':
        return l10n.listingRequestAccepted;
      case 'declined':
        return l10n.listingRequestDeclined;
      case 'cancelled':
        return l10n.listingRequestCancelled;
      default:
        return l10n.listingRequestStatus(status.toUpperCase());
    }
  }

  String _roomTypeLabel(String roomType) {
    final l10n = AppLocalizations.of(context);
    switch (roomType) {
      case 'private':
        return l10n.listingRoomPrivate;
      case 'shared':
        return l10n.listingRoomShared;
      case 'studio':
        return l10n.listingRoomStudio;
      default:
        return roomType;
    }
  }

  Widget _buildPreviousRequestNote(String status, String note) {
    final isDeclined = status == 'declined';
    final color = isDeclined ? context.colors.error : context.colors.onSurfaceVariant;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDeclined ? context.colors.errorContainer : context.colors.surfaceLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(isDeclined ? Icons.cancel_outlined : Icons.info_outline, size: 16, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(note, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: color))),
        ],
      ),
    );
  }

  Widget _buildSpecBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: context.colors.surfaceLow, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: context.colors.primary),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: context.colors.onSurfaceVariant)),
        ],
      ),
    );
  }
}