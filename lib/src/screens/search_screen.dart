import 'package:flutter/material.dart';

import '../constants/app_layout.dart';
import '../data/dummy_properties.dart';
import '../models/property.dart';
import '../search/property_search.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import '../widgets/property_card.dart';
import 'property_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  SearchFilters _filters = const SearchFilters();

  List<Property> get _results => filterProperties(dummyProperties, _filters);

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton.filledTonal(
              onPressed: _openFilterSheet,
              icon: const Icon(Icons.tune_rounded),
              tooltip: 'Filters',
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          18,
          8,
          18,
          AppLayout.bottomNavContentPadding,
        ),
        children: [
          Text(
            'Ghar Jagga Search',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            'Location, budget ra property type anusar khojnuहोस्.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.location_on_outlined),
              hintText: 'Location search: Kathmandu, Baneshwor...',
            ),
            onChanged: (value) => setState(() {
              _filters = _filters.copyWith(locationQuery: value);
            }),
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openFilterSheet,
                  icon: const Icon(Icons.filter_list_rounded),
                  label: Text(
                    _filters.hasActiveFilters ? 'Filters applied' : 'Filters',
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                    foregroundColor: AppTheme.accentBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SortMenu(
                  value: _filters.sortOption,
                  onChanged: (sort) => setState(() {
                    _filters = _filters.copyWith(sortOption: sort);
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ActiveFilterSummary(filters: _filters),
          const SizedBox(height: 16),
          Text(
            '${results.length} properties found',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          if (results.isEmpty)
            const _EmptyState()
          else
            ...results.map(
              (property) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: PropertyCard(
                  property: property,
                  compact: true,
                  heroTag: 'search-${property.id}',
                  onTap: () =>
                      _openDetail(context, property, 'search-${property.id}'),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openFilterSheet() async {
    final updated = await showModalBottomSheet<SearchFilters>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (context) => _FilterBottomSheet(initialFilters: _filters),
    );

    if (updated != null) {
      setState(() => _filters = updated);
    }
  }

  void _openDetail(BuildContext context, Property property, String heroTag) {
    Navigator.of(context).push(
      premiumRoute(PropertyDetailScreen(property: property, heroTag: heroTag)),
    );
  }
}

class _SortMenu extends StatelessWidget {
  const _SortMenu({required this.value, required this.onChanged});

  final SortOption value;
  final ValueChanged<SortOption> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<SortOption>(
      initialValue: value,
      isExpanded: true,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.sort_rounded),
        contentPadding: EdgeInsets.symmetric(horizontal: 8),
      ),
      items: SortOption.values
          .map(
            (sort) =>
                DropdownMenuItem(value: sort, child: Text(_sortLabel(sort))),
          )
          .toList(),
      onChanged: (sort) {
        if (sort != null) onChanged(sort);
      },
    );
  }
}

class _ActiveFilterSummary extends StatelessWidget {
  const _ActiveFilterSummary({required this.filters});

  final SearchFilters filters;

  @override
  Widget build(BuildContext context) {
    final labels = [
      ...filters.propertyTypes.map((type) => type.typeLabel),
      ...filters.listingTypes.map((type) => type.listingLabel),
      ...filters.cities,
      ...filters.areaUnits,
      if (filters.minPrice != null) 'Min Rs. ${filters.minPrice}',
      if (filters.maxPrice != null) 'Max Rs. ${filters.maxPrice}',
    ];

    if (labels.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: labels
          .map(
            (label) => Chip(
              visualDensity: VisualDensity.compact,
              label: Text(label),
              backgroundColor: AppTheme.softBlue,
            ),
          )
          .toList(),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  const _FilterBottomSheet({required this.initialFilters});

  final SearchFilters initialFilters;

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  late SearchFilters _draft = widget.initialFilters;
  late final TextEditingController _minPriceController = TextEditingController(
    text: widget.initialFilters.minPrice?.toString() ?? '',
  );
  late final TextEditingController _maxPriceController = TextEditingController(
    text: widget.initialFilters.maxPrice?.toString() ?? '',
  );

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.55,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              width: 42,
              height: 4,
              margin: const EdgeInsets.only(top: 10, bottom: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
                children: [
                  Text(
                    'Filter Properties',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('Afno budget, city ra property type channuहोस्.'),
                  const SizedBox(height: 18),
                  _FilterSection(
                    title: 'Price range',
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _minPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Min price',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _maxPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Max price',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _FilterSection(
                    title: 'Property type',
                    child: _ChoiceWrap<PropertyType>(
                      values: PropertyType.values,
                      selected: _draft.propertyTypes,
                      labelFor: (type) => type.typeLabel,
                      onChanged: (selected) => setState(() {
                        _draft = _draft.copyWith(propertyTypes: selected);
                      }),
                    ),
                  ),
                  _FilterSection(
                    title: 'Purpose',
                    child: _ChoiceWrap<ListingType>(
                      values: ListingType.values,
                      selected: _draft.listingTypes,
                      labelFor: (type) => type.listingLabel,
                      onChanged: (selected) => setState(() {
                        _draft = _draft.copyWith(listingTypes: selected);
                      }),
                    ),
                  ),
                  _FilterSection(
                    title: 'City',
                    child: _ChoiceWrap<String>(
                      values: const [
                        'Kathmandu',
                        'Lalitpur',
                        'Bhaktapur',
                        'Pokhara',
                        'Butwal',
                        'Chitwan',
                      ],
                      selected: _draft.cities,
                      labelFor: (city) => city,
                      onChanged: (selected) => setState(() {
                        _draft = _draft.copyWith(cities: selected);
                      }),
                    ),
                  ),
                  _FilterSection(
                    title: 'Area unit',
                    child: _ChoiceWrap<String>(
                      values: const ['Aana', 'Ropani', 'Kattha', 'Dhur'],
                      selected: _draft.areaUnits,
                      labelFor: (unit) => unit,
                      onChanged: (selected) => setState(() {
                        _draft = _draft.copyWith(areaUnits: selected);
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _reset,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _apply,
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _reset() {
    setState(() {
      _draft = SearchFilters(
        locationQuery: widget.initialFilters.locationQuery,
      );
      _minPriceController.clear();
      _maxPriceController.clear();
    });
  }

  void _apply() {
    final minPrice = int.tryParse(
      _minPriceController.text.replaceAll(',', '').trim(),
    );
    final maxPrice = int.tryParse(
      _maxPriceController.text.replaceAll(',', '').trim(),
    );

    Navigator.of(context).pop(
      _draft.copyWith(
        minPrice: minPrice,
        clearMinPrice: minPrice == null,
        maxPrice: maxPrice,
        clearMaxPrice: maxPrice == null,
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  const _FilterSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _ChoiceWrap<T> extends StatelessWidget {
  const _ChoiceWrap({
    required this.values,
    required this.selected,
    required this.labelFor,
    required this.onChanged,
  });

  final List<T> values;
  final Set<T> selected;
  final String Function(T value) labelFor;
  final ValueChanged<Set<T>> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: values.map((value) {
        final isSelected = selected.contains(value);
        return FilterChip(
          selected: isSelected,
          label: Text(labelFor(value)),
          checkmarkColor: Colors.white,
          selectedColor: AppTheme.primaryGreen,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : AppTheme.textDark,
            fontWeight: FontWeight.w800,
          ),
          onSelected: (_) {
            final next = {...selected};
            isSelected ? next.remove(value) : next.add(value);
            onChanged(next);
          },
        );
      }).toList(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 28),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: AppTheme.softBlue,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: AppTheme.accentBlue,
              size: 38,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No properties found',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            'Filter ali change garera feri try गर्नुहोस्.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

String _sortLabel(SortOption sort) {
  return switch (sort) {
    SortOption.latest => 'Latest',
    SortOption.priceLowToHigh => 'Price Low to High',
    SortOption.priceHighToLow => 'Price High to Low',
    SortOption.mostViewed => 'Most Viewed',
  };
}

extension on PropertyType {
  String get typeLabel => switch (this) {
    PropertyType.house => 'House',
    PropertyType.land => 'Land',
    PropertyType.flat => 'Flat',
    PropertyType.room => 'Room',
    PropertyType.commercial => 'Commercial',
  };
}

extension on ListingType {
  String get listingLabel => switch (this) {
    ListingType.sale => 'Sale',
    ListingType.rent => 'Rent',
  };
}
