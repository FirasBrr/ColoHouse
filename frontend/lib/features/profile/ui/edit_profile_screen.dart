import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/ui/widgets/auth_field.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});
  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _firstName;
  late TextEditingController _lastName;
  late TextEditingController _phone;
  late TextEditingController _bio;
  late TextEditingController _institution;
  late TextEditingController _occupation;

  int? _cityId;
  bool _saving = false;
  bool _uploadingImage = false; // <-- Added for the avatar loader
  String? _error;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authProvider).user!;
    _firstName = TextEditingController(text: user.firstName);
    _lastName = TextEditingController(text: user.lastName);
    _phone = TextEditingController(text: user.phone);
    _bio = TextEditingController(text: user.bio);
    _institution = TextEditingController(text: user.institution);
    _occupation = TextEditingController(text: user.occupation);
    _cityId = user.city?.id;
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _phone.dispose();
    _bio.dispose();
    _institution.dispose();
    _occupation.dispose();
    super.dispose();
  }

  // --- IMAGE UPLOAD LOGIC ---
  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    
    if (picked == null) return;

    setState(() => _uploadingImage = true);
    try {
      await ref.read(authRepoProvider).api.uploadProfilePicture(picked.path);
      await ref.read(authProvider.notifier).refreshUser(); 
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).profilePictureUpdated)),
        );
      }
    } on AuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message), backgroundColor: context.colors.error),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).profileErrorDetail('$e')), backgroundColor: context.colors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _uploadingImage = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(authRepoProvider).updateProfile({
        'first_name': _firstName.text.trim(),
        'last_name': _lastName.text.trim(),
        'phone': _phone.text.trim(),
        'bio': _bio.text.trim(),
        'institution': _institution.text.trim(),
        'occupation': _occupation.text.trim(),
        'city_id': _cityId,
      });
      await ref.read(authProvider.notifier).refreshUser();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.profileUpdated)),
        );
        context.pop();
      }
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = l10n.profileUnexpectedError('$e'));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final citiesAsync = ref.watch(cityListProvider);
    final user = ref.watch(authProvider).user;

    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(title: Text(l10n.profileEditProfile)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Verification status banner ---
                if (user != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: user.isVerified
                          ? context.colors.secondaryContainer.withValues(alpha: 0.4)
                          : context.colors.tertiaryFixed.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          user.isVerified ? Icons.verified : Icons.info_outline,
                          size: 18,
                          color: user.isVerified ? context.colors.primaryDark : context.colors.tertiary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            user.isVerified
                                ? l10n.profileAccountVerified
                                : l10n.profileVerificationHint,
                            style: TextStyle(
                              fontSize: 12,
                              color: user.isVerified ? context.colors.primaryDark : context.colors.tertiary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),

                // --- Avatar Uploader (UPDATED) ---
                Center(
                  child: Column(
                    children: [
                      InkWell(
                        onTap: _uploadingImage ? null : _pickAndUploadImage,
                        borderRadius: BorderRadius.circular(48),
                        child: Stack(
                          children: [
                            Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colors.secondaryContainer.withValues(alpha: 0.4),
                                border: Border.all(
                                  color: context.colors.primary.withValues(alpha: 0.25),
                                  width: 3,
                                ),
                              ),
                              child: ClipOval(
                                child: _uploadingImage
                                    ? const Center(child: CircularProgressIndicator())
                                    : user?.profilePicture != null && user!.profilePicture!.isNotEmpty
                                        ? Image.network(
                                            user.profilePicture!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) => Icon(Icons.person, size: 48, color: context.colors.outline),
                                          )
                                        : Icon(Icons.person, size: 48, color: context.colors.outline),
                              ),
                            ),
                            PositionedDirectional(
                              bottom: 0,
                              end: 0,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: context.colors.primary,
                                  border: Border.all(color: context.colors.surface, width: 2),
                                ),
                                child: const Icon(Icons.photo_camera, size: 16, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.profileTapToChangePhoto,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                if (_error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.colors.errorContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: context.colors.error, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(_error!, style: TextStyle(color: context.colors.error, fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                Row(
                  children: [
                    Expanded(
                      child: AuthField(
                        controller: _firstName,
                        label: l10n.authFirstName,
                        validator: (v) => (v == null || v.trim().isEmpty) ? l10n.validationRequired : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AuthField(
                        controller: _lastName,
                        label: l10n.authLastName,
                        validator: (v) => (v == null || v.trim().isEmpty) ? l10n.validationRequired : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                AuthField(
                  controller: _phone,
                  label: l10n.profilePhoneNumber,
                  hint: '+216 12 345 678',
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _bio,
                  maxLines: 3,
                  maxLength: 500,
                  decoration: InputDecoration(
                    labelText: l10n.profileBio,
                    hintText: l10n.profileBioHint,
                    border: const OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 8),

                AuthField(
                  controller: _institution,
                  label: l10n.profileInstitutionLabel,
                  hint: l10n.profileInstitutionHint,
                  prefixIcon: Icons.school_outlined,
                ),
                const SizedBox(height: 16),

                AuthField(
                  controller: _occupation,
                  label: l10n.profileOccupationLabel,
                  hint: l10n.profileOccupationHint,
                  prefixIcon: Icons.work_outline,
                ),
                const SizedBox(height: 16),

                citiesAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                  error: (e, _) => Text(
                    l10n.profileCitiesLoadError('$e'),
                    style: TextStyle(color: context.colors.error),
                  ),
                  data: (cities) => DropdownButtonFormField<int?>(
                    initialValue: _cityId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.profileCityOptional,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      DropdownMenuItem<int?>(
                        value: null,
                        child: Text(l10n.profileCityNone),
                      ),
                      ...cities.map(
                        (c) => DropdownMenuItem<int?>(
                          value: c.id,
                          child: Text(
                            c.region.isEmpty ? c.name : '${c.name} — ${c.region}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                    onChanged: (v) => setState(() => _cityId = v),
                  ),
                ),
                const SizedBox(height: 24),

                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5),
                        )
                      : Text(l10n.profileSaveChanges),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _saving ? null : () => context.pop(),
                  child: Text(l10n.commonCancel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}