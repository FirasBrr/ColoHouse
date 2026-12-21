import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/forms/form_validators.dart';
import '../../core/widgets/app_drawer.dart';
import '../../core/widgets/success_dialog.dart';
import '../../l10n/app_localizations.dart';
import '../../core/errors/auth_exception.dart';
import '../auth/providers/auth_provider.dart';
import '../auth/ui/widgets/auth_field.dart';
import '../ai/data/ai_api.dart';
import '../ai/providers/ai_providers.dart';
import '../ai/ui/ai_draft_card.dart';

class PostTab extends ConsumerStatefulWidget {
  const PostTab({super.key});

  @override
  ConsumerState<PostTab> createState() => _PostTabState();
}

class _PostTabState extends ConsumerState<PostTab> {
  final _formKey = GlobalKey<FormState>();
  
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _rent = TextEditingController();
  final _deposit = TextEditingController();
  final _address = TextEditingController();
  final _rules = TextEditingController();
  
  String _roomType = 'private';
  int? _cityId;
  DateTime _moveInDate = DateTime.now().add(const Duration(days: 7));
  LatLng _point = const LatLng(36.8065, 10.1815);
  
  final List<XFile> _selectedImages = []; 
  bool _loading = false;
  String? _error;
  // Snap & Post
  bool _drafting = false;
  ListingDraft? _draft;

  @override
  void dispose() {
    _title.dispose(); _desc.dispose(); _rent.dispose();
    _deposit.dispose(); _address.dispose(); _rules.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final pickedList = await picker.pickMultiImage(imageQuality: 70);
    
    if (pickedList.isNotEmpty) {
      setState(() {
        _selectedImages.addAll(pickedList);
        if (_selectedImages.length > 5) {
          _selectedImages.removeRange(5, _selectedImages.length); // Max 5 photos
        }
      });
    }
  }

  // Snap & Post: Gemini looks at the photos and fills in the form; the host checks it before publishing
  Future<void> _fillWithAi() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _drafting = true);
    try {
      final draft = await ref.read(aiApiProvider).listingDraft(
            _selectedImages.map((image) => image.path).toList(),
            cityId: _cityId,
          );
      if (!mounted) return;
      if (!draft.byAi) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.aiDraftUnavailable)));
      } else if (!draft.isRoom) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.aiDraftNotRoom), backgroundColor: context.colors.error));
      } else {
        _title.text = draft.title;
        _desc.text = draft.amenities.isEmpty
            ? draft.description
            : '${draft.description}\n\n${l10n.aiDraftIncluded(draft.amenities.join(', '))}';
        if (_rent.text.trim().isEmpty && draft.suggestedRent != null) _rent.text = '${draft.suggestedRent}';
        if (draft.roomType != null) _roomType = draft.roomType!;
      }
      setState(() => _draft = draft);
    } on AuthException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message), backgroundColor: context.colors.error));
    } finally {
      if (mounted) setState(() => _drafting = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _moveInDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _moveInDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_cityId == null) {
      setState(() => _error = AppLocalizations.of(context).homePostSelectCity);
      return;
    }
    if (_selectedImages.isEmpty) {
      setState(() => _error = AppLocalizations.of(context).homePostPhotoRequired);
      return;
    }

    setState(() { _loading = true; _error = null; });

    try {
      final repo = ref.read(authRepoProvider);
      
      final listingId = await repo.api.createListing(
        title: _title.text.trim(),
        description: _desc.text.trim(),
        rent: int.parse(_rent.text.trim()),
        deposit: _deposit.text.trim().isEmpty ? 0 : int.parse(_deposit.text.trim()),
        roomType: _roomType,
        cityId: _cityId!,
        address: _address.text.trim(),
        latitude: _point.latitude,
        longitude: _point.longitude,
        availableFrom: _moveInDate.toIso8601String().substring(0, 10),
        rules: _rules.text.trim(),
      );

      // Upload images in order (first image will be the cover)
      final paths = _selectedImages.map((e) => e.path).toList();
      await repo.api.uploadMultiplePhotos(listingId, paths);
      
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        await showSuccessDialog(context, title: l10n.postSuccessTitle, message: l10n.postSuccessMessage);
        if (!mounted) return;
        _title.clear(); _desc.clear(); _rent.clear(); _deposit.clear();
        _address.clear(); _rules.clear();
        setState(() {
          _selectedImages.clear();
          _draft = null;
        });
        
        ref.invalidate(listingsProvider(''));
        ref.invalidate(myListingsProvider);
        context.go('/search'); 
      }
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = AppLocalizations.of(context).commonError);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final citiesAsync = ref.watch(cityListProvider);

    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(
        title: Text(l10n.homePostTitle),
        centerTitle: true,
        leading: const DrawerMenuButton(),
      ),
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

                // ===== PHOTOS SECTION =====
                Text(l10n.homePostPhotos, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(l10n.homePostPhotosHint, style: TextStyle(fontSize: 12, color: context.colors.outline)),
                const SizedBox(height: 12),
                
                // CENTERED PHOTO PICKER
                Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 1. Render Selected Images
                        ...List.generate(_selectedImages.length, (index) {
                          return Padding(
                            padding: const EdgeInsetsDirectional.only(end: 12),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.file(
                                    File(_selectedImages[index].path),
                                    width: 110, 
                                    height: 110, 
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                if (index == 0)
                                  PositionedDirectional(
                                    bottom: 4, start: 4,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: context.colors.primary, borderRadius: BorderRadius.circular(8)),
                                      child: Text(l10n.homePostCover, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                    ),
                                  ),
                                PositionedDirectional(
                                  top: 4, end: 4,
                                  child: InkWell(
                                    onTap: () => setState(() => _selectedImages.removeAt(index)),
                                    child: Container(
                                      decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                      padding: const EdgeInsets.all(4),
                                      child: const Icon(Icons.close, size: 16, color: Colors.white),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          );
                        }),
                        
                        // 2. Render the Add Button at the end
                        if (_selectedImages.length < 5)
                          InkWell(
                            onTap: _pickImages,
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 110, height: 110,
                              decoration: BoxDecoration(
                                color: context.colors.surfaceLow,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: context.colors.outlineVariant, style: BorderStyle.solid),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo_outlined, color: context.colors.primary, size: 28),
                                  const SizedBox(height: 8),
                                  Text(l10n.homePostAddPhoto, style: TextStyle(fontSize: 12, color: context.colors.primary, fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (_selectedImages.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  AiDraftCard(loading: _drafting, draft: _draft, onPressed: _fillWithAi),
                ],
                const SizedBox(height: 24),

                // ===== DETAILS SECTION =====
                _SectionCard(
                  title: l10n.homePostDetails,
                  children: [
                    AuthField(controller: _title, label: l10n.homePostTitleLabel, hint: l10n.homePostTitleHint, validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, min: 5, max: 120)),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _desc,
                      maxLines: 3,
                      decoration: InputDecoration(labelText: l10n.homePostDescription, border: const OutlineInputBorder(), alignLabelWithHint: true),
                      validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, min: 10, max: 3000),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: AuthField(controller: _rent, label: l10n.homePostRent, keyboardType: TextInputType.number, validator: (v) => FormValidators.amount(AppLocalizations.of(context), v))),
                        const SizedBox(width: 12),
                        Expanded(child: AuthField(controller: _deposit, label: l10n.homePostDeposit, keyboardType: TextInputType.number, validator: (v) => FormValidators.amount(AppLocalizations.of(context), v, required: false, min: 0))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      // initialValue is only read once: the key rebuilds the field when the AI picks the room type
                      key: ValueKey(_roomType),
                      initialValue: _roomType,
                      decoration: InputDecoration(labelText: l10n.homeRoomType, border: const OutlineInputBorder()),
                      items: [
                        DropdownMenuItem(value: 'private', child: Text(l10n.homeRoomPrivateRoom)),
                        DropdownMenuItem(value: 'shared', child: Text(l10n.homeRoomSharedRoom)),
                        DropdownMenuItem(value: 'studio', child: Text(l10n.homeRoomStudio)),
                      ],
                      onChanged: (v) => setState(() => _roomType = v!),
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: _pickDate,
                      child: InputDecorator(
                        decoration: InputDecoration(labelText: l10n.homePostAvailableFrom, border: const OutlineInputBorder(), suffixIcon: const Icon(Icons.calendar_today, size: 20)),
                        child: Text(DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(_moveInDate), style: const TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ===== LOCATION SECTION =====
                _SectionCard(
                  title: l10n.homePostLocation,
                  children: [
                    citiesAsync.when(
                      loading: () => const LinearProgressIndicator(),
                      error: (e, _) => Text(e is AuthException ? e.message : l10n.homeCitiesLoadError),
                      data: (cities) => DropdownButtonFormField<int>(
                        initialValue: _cityId,
                        decoration: InputDecoration(labelText: l10n.homeCity, border: const OutlineInputBorder()),
                        items: cities.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
                        onChanged: (v) => setState(() => _cityId = v),
                        validator: (v) => v == null ? l10n.validationRequired : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AuthField(controller: _address, label: l10n.homePostAddress, hint: l10n.homePostAddressHint, validator: (v) => FormValidators.requiredText(AppLocalizations.of(context), v, max: 255)),
                    const SizedBox(height: 12),
                    Text(l10n.homePostPinpoint, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 8),
                    Container(
                      height: 200,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: context.colors.outlineVariant)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: _point,
                            initialZoom: 13,
                            onTap: (_, p) => setState(() => _point = p),
                          ),
                          children: [
                            TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: 'com.colohouse.app'),
                            MarkerLayer(markers: [Marker(point: _point, width: 40, height: 40, child: const Icon(Icons.location_on, color: Colors.red, size: 40))]),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ===== RULES SECTION =====
                _SectionCard(
                  title: l10n.homePostRules,
                  children: [
                    TextFormField(
                      controller: _rules,
                      maxLines: 3,
                      decoration: InputDecoration(hintText: l10n.homePostRulesHint, border: const OutlineInputBorder()),
                      validator: (v) => FormValidators.optionalText(AppLocalizations.of(context), v, max: 1000),
                    ),
                  ],
                ),
                
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: _loading ? null : _submit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _loading 
                      ? const CircularProgressIndicator(color: Colors.white) 
                      : Text(l10n.homePostPublish, style: const TextStyle(fontSize: 16)),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// A reusable widget to group form fields into a clean card
class _SectionCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SectionCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surfaceLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: context.colors.primary)),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}