import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/errors/auth_exception.dart';
import '../../../../core/forms/form_validators.dart';
import '../../../../core/theme/app_colors.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/ui/widgets/auth_field.dart';
import '../models/listing.dart';
import '../../../l10n/app_localizations.dart';

class EditListingScreen extends ConsumerStatefulWidget {
  final HousingListing listing;
  const EditListingScreen({super.key, required this.listing});

  @override
  ConsumerState<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends ConsumerState<EditListingScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _title;
  late TextEditingController _desc;
  late TextEditingController _rent;
  late TextEditingController _deposit;
  late TextEditingController _address;
  late TextEditingController _rules;
  
  late bool _isActive;
  
  // Local state to track photos so we can remove them from the UI
  late List<ListingPhoto> _currentPhotos;
  bool _uploading = false;

  // Same limit as the backend
  static const _maxPhotos = 8;

  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.listing.title);
    _desc = TextEditingController(text: widget.listing.description);
    _rent = TextEditingController(text: widget.listing.rent.toString());
    _deposit = TextEditingController(text: widget.listing.deposit.toString());
    _address = TextEditingController(text: widget.listing.address ?? '');
    _rules = TextEditingController(text: widget.listing.rules);
    _isActive = widget.listing.status == 'active';
    _currentPhotos = List.from(widget.listing.photos); // Load existing photos
  }

  @override
  void dispose() {
    _title.dispose(); _desc.dispose(); _rent.dispose();
    _deposit.dispose(); _address.dispose(); _rules.dispose();
    super.dispose();
  }

  Future<void> _deletePhoto(int photoId) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.listingDeletePhotoTitle),
        content: Text(l10n.listingDeletePhotoMessage),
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
      await ref.read(authRepoProvider).api.deleteListingPhoto(widget.listing.id, photoId);
      
      // Remove from local list to update UI immediately
      setState(() {
        _currentPhotos.removeWhere((p) => p.id == photoId);
      });
      
      // Refresh the main details screen and listings feed
      ref.invalidate(listingDetailsProvider(widget.listing.id));
      ref.invalidate(listingsProvider('')); // Reverted back to empty string
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.listingPhotoDeleted)),
        );
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message), backgroundColor: context.colors.error),
        );
      }
    }
  }

  Future<void> _addPhotos() async {
    final l10n = AppLocalizations.of(context);
    final remaining = _maxPhotos - _currentPhotos.length;
    final picked = await ImagePicker().pickMultiImage(imageQuality: 70);
    if (picked.isEmpty || !mounted) return;

    setState(() => _uploading = true);
    try {
      final id = widget.listing.id;
      await ref.read(authRepoProvider).api.uploadMultiplePhotos(id, picked.take(remaining).map((f) => f.path).toList());
      // The upload doesn't return the photos: read the listing again to show them
      ref.invalidate(listingDetailsProvider(id));
      ref.invalidate(listingsProvider(''));
      ref.invalidate(myListingsProvider);
      final fresh = await ref.read(listingDetailsProvider(id).future);
      if (!mounted) return;
      setState(() => _currentPhotos = List.from(fresh.photos));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.listingPhotosAdded)));
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message), backgroundColor: context.colors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);

    setState(() { _loading = true; _error = null; });

    try {
      await ref.read(authRepoProvider).api.updateListing(widget.listing.id, {
        'title': _title.text.trim(),
        'description': _desc.text.trim(),
        'rent': int.parse(_rent.text.trim()),
        'deposit': _deposit.text.trim().isEmpty ? 0 : int.parse(_deposit.text.trim()),
        'address': _address.text.trim(),
        'rules': _rules.text.trim(),
        'status': _isActive ? 'active' : 'paused',
      });

      ref.invalidate(listingsProvider('')); // Reverted back to empty string
      ref.invalidate(listingDetailsProvider(widget.listing.id));
      ref.invalidate(myListingsProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.listingUpdated)),
        );
        context.pop();
      }
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = l10n.commonError);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(title: Text(l10n.listingEditTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: context.colors.errorContainer, borderRadius: BorderRadius.circular(10)),
                    child: Text(_error!, style: TextStyle(color: context.colors.error)),
                  ),
                  const SizedBox(height: 16),
                ],

                // ===== CURRENT PHOTOS SECTION =====
                ...[
                  Text(l10n.listingCurrentPhotos, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(l10n.listingRemovePhotoHint, style: TextStyle(fontSize: 12, color: context.colors.outline)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      // Last tile adds photos (up to 8)
                      itemCount: _currentPhotos.length + (_currentPhotos.length < _maxPhotos ? 1 : 0),
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        if (index == _currentPhotos.length) return _addPhotoTile(l10n);
                        final photo = _currentPhotos[index];
                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                photo.image,
                                width: 100, height: 100, fit: BoxFit.cover,
                              ),
                            ),
                            if (index == 0)
                              PositionedDirectional(
                                bottom: 4, start: 4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(6)),
                                  child: Text(l10n.listingCoverBadge, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                                ),
                              ),
                            PositionedDirectional(
                              top: 4, end: 4,
                              child: InkWell(
                                onTap: () => _deletePhoto(photo.id),
                                child: Container(
                                  decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                  padding: const EdgeInsets.all(4),
                                  child: const Icon(Icons.close, size: 14, color: Colors.white),
                                ),
                              ),
                            )
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Status Toggle
                Container(
                  decoration: BoxDecoration(
                    color: context.colors.surfaceLowest,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: context.colors.outlineVariant),
                  ),
                  child: SwitchListTile(
                    title: Text(l10n.listingActiveToggle),
                    subtitle: Text(l10n.listingActiveToggleHint),
                    value: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                ),
                const SizedBox(height: 20),

                AuthField(controller: _title, label: l10n.listingTitleLabel, validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, min: 5, max: 120)),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _desc,
                  maxLines: 3,
                  decoration: InputDecoration(labelText: l10n.listingDescriptionLabel, border: const OutlineInputBorder(), alignLabelWithHint: true),
                  validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, min: 10, max: 3000),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: AuthField(controller: _rent, label: l10n.listingRentLabel, keyboardType: TextInputType.number, validator: (v) => FormValidators.amount(AppLocalizations.of(context), v))),
                    const SizedBox(width: 12),
                    Expanded(child: AuthField(controller: _deposit, label: l10n.listingDepositLabel, keyboardType: TextInputType.number, validator: (v) => FormValidators.amount(AppLocalizations.of(context), v, required: false, min: 0))),
                  ],
                ),
                const SizedBox(height: 16),
                AuthField(controller: _address, label: l10n.listingAddressLabel, validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, max: 255)),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _rules,
                  maxLines: 2,
                  decoration: InputDecoration(labelText: l10n.listingHouseRules, border: const OutlineInputBorder()),
                  validator: (v) => FormValidators.optionalText(AppLocalizations.of(context), v, max: 1000),
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: _loading ? null : _save,
                  child: _loading ? const CircularProgressIndicator(color: Colors.white) : Text(l10n.listingSaveChanges),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _addPhotoTile(AppLocalizations l10n) {
    return InkWell(
      onTap: _uploading ? null : _addPhotos,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: context.colors.surfaceLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: _uploading
            ? const Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2)))
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, color: context.colors.primary),
                  const SizedBox(height: 6),
                  Text(l10n.listingAddPhotos, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: context.colors.primary)),
                ],
              ),
      ),
    );
  }
}
