import '../models/property.dart';

enum SortOption { latest, priceLowToHigh, priceHighToLow, mostViewed }

class SearchFilters {
  const SearchFilters({
    this.locationQuery = '',
    this.minPrice,
    this.maxPrice,
    this.propertyTypes = const {},
    this.listingTypes = const {},
    this.cities = const {},
    this.areaUnits = const {},
    this.sortOption = SortOption.latest,
  });

  final String locationQuery;
  final int? minPrice;
  final int? maxPrice;
  final Set<PropertyType> propertyTypes;
  final Set<ListingType> listingTypes;
  final Set<String> cities;
  final Set<String> areaUnits;
  final SortOption sortOption;

  bool get hasActiveFilters =>
      locationQuery.trim().isNotEmpty ||
      minPrice != null ||
      maxPrice != null ||
      propertyTypes.isNotEmpty ||
      listingTypes.isNotEmpty ||
      cities.isNotEmpty ||
      areaUnits.isNotEmpty;

  SearchFilters copyWith({
    String? locationQuery,
    int? minPrice,
    bool clearMinPrice = false,
    int? maxPrice,
    bool clearMaxPrice = false,
    Set<PropertyType>? propertyTypes,
    Set<ListingType>? listingTypes,
    Set<String>? cities,
    Set<String>? areaUnits,
    SortOption? sortOption,
  }) {
    return SearchFilters(
      locationQuery: locationQuery ?? this.locationQuery,
      minPrice: clearMinPrice ? null : minPrice ?? this.minPrice,
      maxPrice: clearMaxPrice ? null : maxPrice ?? this.maxPrice,
      propertyTypes: propertyTypes ?? this.propertyTypes,
      listingTypes: listingTypes ?? this.listingTypes,
      cities: cities ?? this.cities,
      areaUnits: areaUnits ?? this.areaUnits,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}

List<Property> filterProperties(
  List<Property> properties,
  SearchFilters filters,
) {
  final query = filters.locationQuery.trim().toLowerCase();

  final results = properties.where((property) {
    final searchableText =
        '${property.title} ${property.location} ${property.city} ${property.typeLabel} ${property.listingLabel}'
            .toLowerCase();
    final matchesQuery = query.isEmpty || searchableText.contains(query);
    final matchesMinPrice =
        filters.minPrice == null || property.priceValue >= filters.minPrice!;
    final matchesMaxPrice =
        filters.maxPrice == null || property.priceValue <= filters.maxPrice!;
    final matchesType =
        filters.propertyTypes.isEmpty ||
        filters.propertyTypes.contains(property.propertyType);
    final matchesPurpose =
        filters.listingTypes.isEmpty ||
        filters.listingTypes.contains(property.listingType);
    final matchesCity =
        filters.cities.isEmpty || filters.cities.contains(property.city);
    final matchesAreaUnit =
        filters.areaUnits.isEmpty ||
        filters.areaUnits.contains(property.areaUnit);

    return matchesQuery &&
        matchesMinPrice &&
        matchesMaxPrice &&
        matchesType &&
        matchesPurpose &&
        matchesCity &&
        matchesAreaUnit;
  }).toList();

  results.sort((a, b) {
    return switch (filters.sortOption) {
      SortOption.latest => a.listedDaysAgo.compareTo(b.listedDaysAgo),
      SortOption.priceLowToHigh => a.priceValue.compareTo(b.priceValue),
      SortOption.priceHighToLow => b.priceValue.compareTo(a.priceValue),
      SortOption.mostViewed => b.views.compareTo(a.views),
    };
  });

  return results;
}
