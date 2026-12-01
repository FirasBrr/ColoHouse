import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/forms/form_validators.dart';
import '../../../core/errors/auth_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/ui/widgets/auth_field.dart';
import '../../matching/providers/matching_providers.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/l10n/text_spacing.dart';
class PreferencesScreen extends ConsumerStatefulWidget {
  const PreferencesScreen({super.key});
  @override
  ConsumerState<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends ConsumerState<PreferencesScreen> {
  final _formKey = GlobalKey<FormState>();
  final _budget = TextEditingController();
  final _maxDistance = TextEditingController();

  String _roomType = '';
  String _sleepSchedule = '';
  double _noiseTolerance = 3;
  double _cleanliness = 3;
  bool _smoker = false;
  bool _acceptsSmokers = true;
  bool _lookingForRoom = false;
  DateTime? _moveInDate;

  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await ref.read(authRepoProvider).getPreferences();
      _budget.text = prefs.budget?.toString() ?? '';
      _maxDistance.text = prefs.maxDistanceToCenter?.toString() ?? '';
      _roomType = prefs.preferredRoomType;
      _sleepSchedule = prefs.sleepSchedule;
      _noiseTolerance = (prefs.noiseTolerance ?? 3).toDouble();
      _cleanliness = (prefs.cleanliness ?? 3).toDouble();
      _smoker = prefs.smoker;
      _acceptsSmokers = prefs.acceptsSmokers;
      _lookingForRoom = prefs.lookingForRoom;
      _moveInDate = prefs.moveInDate;
    } catch (_) {
      // leave defaults
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _budget.dispose();
    _maxDistance.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref.read(authRepoProvider).updatePreferences({
        'budget': _budget.text.trim().isEmpty ? null : int.tryParse(_budget.text.trim()),
        'preferred_room_type': _roomType,
        'move_in_date':
            _moveInDate?.toIso8601String().substring(0, 10),
        'max_distance_to_center': _maxDistance.text.trim().isEmpty
            ? null
            : FormValidators.parseDecimal(_maxDistance.text),
        'sleep_schedule': _sleepSchedule,
        'noise_tolerance': _noiseTolerance.round(),
        'cleanliness': _cleanliness.round(),
        'smoker': _smoker,
        'accepts_smokers': _acceptsSmokers,
        'looking_for_room': _lookingForRoom,
      });
      // New preferences = new compatibility scores (Home, Search and Roommates lists)
      ref.invalidate(matchesProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.profilePreferencesSaved)),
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

  Future<void> _pickMoveInDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _moveInDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) setState(() => _moveInDate = picked);
  }

  String _formatDate(DateTime d) =>
      DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(d);

  String _noiseLabel(AppLocalizations l10n, double v) {
    switch (v.round()) {
      case 1: return l10n.profileNoiseVeryQuiet;
      case 2: return l10n.profileNoiseLow;
      case 3: return l10n.profileNoiseModerate;
      case 4: return l10n.profileNoiseLively;
      default: return l10n.profileNoiseAny;
    }
  }

  String _cleanLabel(AppLocalizations l10n, double v) {
    switch (v.round()) {
      case 1: return l10n.profileCleanChilled;
      case 2: return l10n.profileCleanCasual;
      case 3: return l10n.profileCleanBalanced;
      case 4: return l10n.profileCleanOrganized;
      default: return l10n.profileCleanImmaculate;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(title: Text(l10n.drawerPreferences)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: context.colors.errorContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(_error!,
                        style: TextStyle(color: context.colors.error)),
                  ),
                  const SizedBox(height: 16),
                ],

                // ===== HOUSING =====
                _SectionTitle(l10n.profileSectionHousing, Icons.home_outlined),
                const SizedBox(height: 12),

                AuthField(
                  controller: _budget,
                  label: l10n.profileBudgetLabel,
                  hint: '450',
                  prefixIcon: Icons.payments_outlined,
                  keyboardType: TextInputType.number,
                  validator: (v) => FormValidators.amount(l10n, v, required: false),
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: _roomType,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.profileRoomTypeLabel,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem(value: '', child: Text(l10n.profileNoPreference)),
                    DropdownMenuItem(
                        value: 'private', child: Text(l10n.profileRoomPrivate)),
                    DropdownMenuItem(
                        value: 'shared', child: Text(l10n.profileRoomShared)),
                    DropdownMenuItem(value: 'studio', child: Text(l10n.profileRoomStudio)),
                  ],
                  onChanged: (v) => setState(() => _roomType = v ?? ''),
                ),
                const SizedBox(height: 16),

                AuthField(
                  controller: _maxDistance,
                  label: l10n.profileMaxDistanceLabel,
                  hint: '3.5',
                  prefixIcon: Icons.near_me_outlined,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  validator: (v) => FormValidators.distanceKm(l10n, v),
                ),
                const SizedBox(height: 16),

                // Move-in date picker
                InkWell(
                  onTap: _pickMoveInDate,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    decoration: BoxDecoration(
                      color: context.colors.surfaceLowest,
                      border: Border.all(color: context.colors.outlineVariant),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.event_available_outlined,
                            size: 20, color: context.colors.onSurfaceVariant),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _moveInDate == null
                                ? l10n.profileSelectMoveInDate
                                : _formatDate(_moveInDate!),
                            style: TextStyle(
                              fontSize: 14,
                              color: _moveInDate == null
                                  ? context.colors.outline
                                  : context.colors.onSurface,
                            ),
                          ),
                        ),
                        Icon(Icons.calendar_today_outlined,
                            size: 20, color: context.colors.primary),
                      ],
                    ),
                  ),
                ),
                if (_moveInDate != null)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: () => setState(() => _moveInDate = null),
                      child: Text(l10n.profileClearDate),
                    ),
                  ),

                const SizedBox(height: 24),

                // ===== LIFESTYLE =====
                _SectionTitle(l10n.profileSectionLifestyle, Icons.psychology_outlined),
                const SizedBox(height: 12),

                DropdownButtonFormField<String>(
                  initialValue: _sleepSchedule,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.profileSleepScheduleLabel,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    DropdownMenuItem(value: '', child: Text(l10n.profileNoPreference)),
                    DropdownMenuItem(
                        value: 'early',
                        child: Text(l10n.profileSleepEarly)),
                    DropdownMenuItem(
                        value: 'normal', child: Text(l10n.profileSleepNormal)),
                    DropdownMenuItem(
                        value: 'late', child: Text(l10n.profileSleepLate)),
                  ],
                  onChanged: (v) => setState(() => _sleepSchedule = v ?? ''),
                ),
                const SizedBox(height: 20),

                // Noise tolerance slider
                _SliderRow(
                  icon: Icons.volume_up_outlined,
                  label: l10n.profileNoiseTolerance,
                  value: _noiseTolerance,
                  tag: _noiseLabel(l10n, _noiseTolerance),
                  leftLabel: l10n.profileNoiseMin,
                  rightLabel: l10n.profileNoiseMax,
                  onChanged: (v) => setState(() => _noiseTolerance = v),
                ),
                const SizedBox(height: 16),

                // Cleanliness slider
                _SliderRow(
                  icon: Icons.auto_awesome_outlined,
                  label: l10n.profileCleanliness,
                  value: _cleanliness,
                  tag: _cleanLabel(l10n, _cleanliness),
                  leftLabel: l10n.profileCleanMin,
                  rightLabel: l10n.profileCleanMax,
                  onChanged: (v) => setState(() => _cleanliness = v),
                ),
                const SizedBox(height: 24),

                // ===== PREFERENCES =====
                _SectionTitle(l10n.profileSectionPreferences, Icons.verified_user_outlined),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 4, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.colors.surfaceLowest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text(l10n.profileSmoker),
                        subtitle: Text(
                          l10n.profileSmokerSubtitle,
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: _smoker,
                        onChanged: (v) => setState(() => _smoker = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: Text(l10n.profileAcceptsSmokers),
                        subtitle: Text(
                          l10n.profileAcceptsSmokersSubtitle,
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: _acceptsSmokers,
                        onChanged: (v) =>
                            setState(() => _acceptsSmokers = v),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: Text(l10n.profileLookingForRoom),
                        subtitle: Text(
                          l10n.profileLookingForRoomSubtitle,
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: _lookingForRoom,
                        onChanged: (v) =>
                            setState(() => _lookingForRoom = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                FilledButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5),
                        )
                      : Text(l10n.profileSavePreferences),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: _saving ? null : () => context.pop(),
                  child: Text(l10n.profileDiscardChanges),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- helpers ----------
class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionTitle(this.title, this.icon); 

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: context.colors.primary),
        const SizedBox(width: 8),
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: letterSpacingFor(context, 1),
            color: context.colors.primary,
          ),
        ),
      ],
    );
  }
}

class _SliderRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final double value;
  final String tag;
  final String leftLabel;
  final String rightLabel;
  final ValueChanged<double> onChanged;

  const _SliderRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.tag,
    required this.leftLabel,
    required this.rightLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: context.colors.primary),
            const SizedBox(width: 8),
            Text(AppLocalizations.of(context).profileLabelValue(label, value.round()),
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600)),
            const Spacer(),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: context.colors.secondaryContainer,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(tag,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 1,
          max: 5,
          divisions: 4,
          activeColor: context.colors.primary,
          label: value.round().toString(),
          onChanged: onChanged,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(leftLabel,
                  style: TextStyle(
                      fontSize: 11, color: context.colors.outline)),
              Text(rightLabel,
                  style: TextStyle(
                      fontSize: 11, color: context.colors.outline)),
            ],
          ),
        ),
      ],
    );
  }
}