import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/models/property.dart';
import 'package:gharjagga_com/src/search/property_search.dart';

void main() {
  const house = Property(
    id: 'house',
    title: 'Family House',
    location: 'Budhanilkantha, Kathmandu',
    city: 'Kathmandu',
    price: 'Rs. 2.8 Cr',
    priceValue: 28000000,
    area: '4 Aana',
    areaUnit: 'Aana',
    views: 80,
    listedDaysAgo: 1,
    propertyType: PropertyType.house,
    listingType: ListingType.sale,
    description: 'House for sale',
    ownerName: 'Owner One',
    ownerPhone: '9800000000',
  );

  const flat = Property(
    id: 'flat',
    title: 'Flat for Rent',
    location: 'New Baneshwor, Kathmandu',
    city: 'Kathmandu',
    price: 'Rs. 35,000/month',
    priceValue: 35000,
    area: '2BHK',
    areaUnit: 'Aana',
    views: 120,
    listedDaysAgo: 3,
    propertyType: PropertyType.flat,
    listingType: ListingType.rent,
    description: 'Flat for rent',
    ownerName: 'Owner Two',
    ownerPhone: '9811111111',
  );

  const land = Property(
    id: 'land',
    title: 'Land for Sale',
    location: 'Tikathali, Lalitpur',
    city: 'Lalitpur',
    price: 'Rs. 38 Lakh/Aana',
    priceValue: 3800000,
    area: '6 Aana',
    areaUnit: 'Aana',
    views: 40,
    listedDaysAgo: 2,
    propertyType: PropertyType.land,
    listingType: ListingType.sale,
    description: 'Land for sale',
    ownerName: 'Owner Three',
    ownerPhone: '9822222222',
  );

  const properties = [house, flat, land];

  test(
    'filters properties by location, type, purpose, city, area unit, and price',
    () {
      final results = filterProperties(
        properties,
        const SearchFilters(
          locationQuery: 'baneshwor',
          propertyTypes: {PropertyType.flat},
          listingTypes: {ListingType.rent},
          cities: {'Kathmandu'},
          areaUnits: {'Aana'},
          minPrice: 30000,
          maxPrice: 40000,
        ),
      );

      expect(results, [flat]);
    },
  );

  test('sorts properties by latest, price, and most viewed', () {
    expect(
      filterProperties(
        properties,
        const SearchFilters(sortOption: SortOption.latest),
      ),
      [house, land, flat],
    );
    expect(
      filterProperties(
        properties,
        const SearchFilters(sortOption: SortOption.priceLowToHigh),
      ),
      [flat, land, house],
    );
    expect(
      filterProperties(
        properties,
        const SearchFilters(sortOption: SortOption.priceHighToLow),
      ),
      [house, land, flat],
    );
    expect(
      filterProperties(
        properties,
        const SearchFilters(sortOption: SortOption.mostViewed),
      ),
      [flat, house, land],
    );
  });

  test('returns an empty list when no property matches', () {
    final results = filterProperties(
      properties,
      const SearchFilters(
        cities: {'Chitwan'},
        propertyTypes: {PropertyType.commercial},
      ),
    );

    expect(results, isEmpty);
  });
}
