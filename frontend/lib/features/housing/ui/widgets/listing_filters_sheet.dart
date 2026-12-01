import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/errors/auth_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/providers/auth_provider.dart';
import '../../models/listing_filters.dart';

// Opens the search filters. Returns the new filters, or null if the sheet was dismissed.
Future<ListingFilters?> showListingFiltersSheet(BuildContext context, ListingFilters current) {
  return showModalBottomSheet<ListingFilters>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: true, // Cover the bottom navigation bar
    backgroundColor: context.colors.surfaceLowest,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (_) => ListingFiltersSheet(initial: current),
  );
}

class ListingFiltersSheet extends ConsumerStatefulWidget {
  final ListingFilters initial;

  const ListingFiltersSheet({super.key, required this.initial});

  @override
  ConsumerState<ListingFiltersSheet> createState() => _ListingFiltersSheetState();
}

class _ListingFiltersSheetState extends ConsumerState<ListingFiltersSheet> {
  static const _maxRadiusKm = 50.0;

  int? _cityId;
  String? _roomType;
  late final TextEditingController _minRent;
  late final TextEditingController _maxRent;
  DateTime? _availableBy;
  double? _radiusKm;
  String _ordering = 'newest';
  String? _rentError;

  @override
  void initState() {
    super.initState();
    final f = widget.initial;
    _cityId = f.cityId;
    _roomType = f.roomType;
    _minRent = TextEditingController(text: f.minRent?.toString() ?? '');
    _maxRent = TextEditingController(text: f.maxRent?.toString() ?? '');
    _availableBy = f.availableBy;
    _radiusKm = f.radiusKm?.clamp(1, _maxRadiusKm).toDouble();
    _ordering = f.ordering == 'distance' && f.cityId == null ? 'newest' : f.ordering;
  }

  @override
  void dispose() {
    _minRent.dispose();
    _maxRent.dispose();
    super.dispose();
  }

  void _setCity(int? id) {
    setState(() {
      _cityId = id;
      // Distance filters use the city center, so they go away with the city
      if (id == null) {
        _radiusKm = null;
        if (_ordering == 'distance') _ordering = 'newest';
      }
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = _availableBy;
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null || current.isBefore(today) ? today : current,
      firstDate: today,
      lastDate: today.add(const Duration(days: 730)),
    );
    if (picked != null) setState(() => _availableBy = picked);
  }

  void _reset() {
    setState(() {
      _cityId = null;
      _roomType = null;
      _minRent.clear();
      _maxRent.clear();
      _availableBy = null;
      _radiusKm = null;
      _ordering = 'newest';
      _rentError = null;
    });
  }

  void _apply() {
    final minRent = int.tryParse(_minRent.text.trim());
    final maxRent = int.tryParse(_maxRent.text.trim());
    if (minRent != null && maxRent != null && minRent > maxRent) {
      setState(() => _rentError = AppLocalizations.of(context).homeFilterRentError);
      return;
    }
    Navigator.of(context).pop(widget.initial.copyWith(
      cityId: _cityId,
      roomType: _roomType,
      minRent: minRent,
      maxRent: maxRent,
      availableBy: _availableBy,
      radiusKm: _cityId == null ? null : _radiusKm,
      ordering: _ordering,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final citiesAsync = ref.watch(cityListProvider);
    final hasCity = _cityId != null;
    final media = MediaQuery.of(context);

    final roomTypeLabels = <String?, String>{
      null: l10n.homeFilterAny,
      'private': l10n.homeRoomPrivate,
      'shared': l10n.homeRoomShared,
      'studio': l10n.homeRoomStudio,
    };

    final sortLabels = {
      'newest': l10n.homeSortNewest,
      'rent': l10n.homeSortPriceLow,
      '-rent': l10n.homeSortPriceHigh,
      'distance': l10n.homeSortDistance,
    };

    return Padding(
      // Stay above the keyboard while typing a price
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.85),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle + header
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 40, height: 4,
              decoration: BoxDecoration(color: context.colors.outlineVariant, borderRadius: BorderRadius.circular(99)),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 8),
              child: Row(
                children: [
                  Text(l10n.homeFilters, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: context.colors.onSurface)),
                  const Spacer(),
                  IconButton(
                    icon: Icon(Icons.close, color: context.colors.onSurfaceVariant),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ===== CITY =====
                    _SectionLabel(l10n.homeCity),
                    citiesAsync.when(
                      loading: () => const LinearProgressIndicator(),
                      error: (e, _) => Text(e is AuthException ? e.message : l10n.homeCitiesLoadError, style: TextStyle(color: context.colors.error)),
                      data: (cities) => DropdownButtonFormField<int?>(
                        key: ValueKey('city-$_cityId'), // Rebuild after Reset
                        initialValue: cities.any((c) => c.id == _cityId) ? _cityId : null,
                        isExpanded: true,
                        decoration: const InputDecoration(prefixIcon: Icon(Icons.location_city, size: 20)),
                        items: [
                          DropdownMenuItem<int?>(value: null, child: Text(l10n.homeFilterAnyCity)),
                          ...cities.map((c) => DropdownMenuItem<int?>(value: c.id, child: Text(c.name))),
                        ],
                        onChanged: _setCity,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ===== ROOM TYPE =====
                    _SectionLabel(l10n.homeRoomType),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: roomTypeLabels.entries.map((e) {
                        final selected = _roomType == e.key;
                        return ChoiceChip(
                          label: Text(e.value),
                          selected: selected,
                          showCheckmark: false,
                          onSelected: (_) => setState(() => _roomType = e.key),
                          selectedColor: context.colors.primary,
                          backgroundColor: context.colors.surfaceLow,
                          side: BorderSide.none,
                          shape: const StadiumBorder(),
                          labelStyle: TextStyle(
                            color: selected ? Colors.white : context.colors.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // ===== PRICE =====
                    _SectionLabel(l10n.homeFilterMonthlyRent),
                    Row(
                      children: [
                        Expanded(child: _rentField(_minRent, l10n.homeFilterMin, '0')),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text('-', style: TextStyle(color: context.colors.outline, fontSize: 18)),
                        ),
                        Expanded(child: _rentField(_maxRent, l10n.homeFilterMax, l10n.homeFilterNoLimit)),
                      ],
                    ),
                    if (_rentError != null)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(top: 6, start: 4),
                        child: Text(_rentError!, style: TextStyle(color: context.colors.error, fontSize: 12)),
                      ),
                    const SizedBox(height: 20),

                    // ===== AVAILABILITY =====
                    _SectionLabel(l10n.homeFilterAvailableBy),
                    InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(12),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.calendar_today, size: 20),
                          suffixIcon: _availableBy == null
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.close, size: 18),
                                  onPressed: () => setState(() => _availableBy = null),
                                ),
                        ),
                        child: Text(
                          _availableBy == null
                              ? l10n.homeFilterAnyDate
                              : DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(_availableBy!),
                          style: TextStyle(fontSize: 16, color: _availableBy == null ? context.colors.outline : context.colors.onSurface),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ===== DISTANCE =====
                    _SectionLabel(l10n.homeFilterDistance),
                    Row(
                      children: [
                        Icon(Icons.radar, size: 18, color: hasCity ? context.colors.primary : context.colors.outline),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            !hasCity
                                ? l10n.homeFilterChooseCity
                                : _radiusKm == null
                                    ? l10n.homeFilterAnyDistance
                                    : l10n.homeFilterWithinKm(_radiusKm!.round()),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: hasCity ? context.colors.onSurface : context.colors.outline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _radiusKm ?? 0,
                      min: 0,
                      max: _maxRadiusKm,
                      divisions: _maxRadiusKm.toInt(),
                      activeColor: context.colors.primary,
                      label: _radiusKm == null ? l10n.homeFilterAny : l10n.homeKm('${_radiusKm!.round()}'),
                      onChanged: hasCity ? (v) => setState(() => _radiusKm = v == 0 ? null : v) : null,
                    ),
                    const SizedBox(height: 12),

                    // ===== SORT =====
                    _SectionLabel(l10n.homeFilterSortBy),
                    DropdownButtonFormField<String>(
                      key: ValueKey('sort-$_ordering-$hasCity'), // Rebuild when Distance appears / disappears
                      initialValue: _ordering,
                      isExpanded: true,
                      decoration: const InputDecoration(prefixIcon: Icon(Icons.sort, size: 20)),
                      items: [
                        for (final o in ListingFilters.orderings)
                          if (o != 'distance' || hasCity) DropdownMenuItem(value: o, child: Text(sortLabels[o]!)),
                      ],
                      onChanged: (v) => setState(() => _ordering = v ?? 'newest'),
                    ),
                  ],
                ),
              ),
            ),

            // ===== ACTIONS =====
            const Divider(height: 1),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _reset,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          foregroundColor: context.colors.primary,
                          side: BorderSide(color: context.colors.outlineVariant),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(l10n.homeFilterReset, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton(
                        onPressed: _apply,
                        child: Text(l10n.homeFilterApply),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rentField(TextEditingController controller, String label, String hint) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
      onChanged: (_) {
        if (_rentError != null) setState(() => _rentError = null);
      },
      decoration: InputDecoration(labelText: label, hintText: hint),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: context.colors.onSurface)),
    );
  }
}
