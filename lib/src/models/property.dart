enum PropertyType { house, land, flat, room, commercial }

enum ListingType { sale, rent }

class Property {
  const Property({
    required this.id,
    required this.title,
    required this.location,
    required this.city,
    required this.price,
    required this.priceValue,
    required this.area,
    required this.areaUnit,
    required this.views,
    required this.listedDaysAgo,
    this.imageAssets = const [],
    this.bedrooms = 0,
    this.bathrooms = 0,
    this.parking = 'N/A',
    this.roadAccess = 'N/A',
    this.furnishing = 'Unfurnished',
    this.overview = '',
    required this.propertyType,
    required this.listingType,
    required this.description,
    required this.ownerName,
    required this.ownerPhone,
  });

  final String id;
  final String title;
  final String location;
  final String city;
  final String price;
  final int priceValue;
  final String area;
  final String areaUnit;
  final int views;
  final int listedDaysAgo;
  final List<String> imageAssets;
  final int bedrooms;
  final int bathrooms;
  final String parking;
  final String roadAccess;
  final String furnishing;
  final String overview;
  final PropertyType propertyType;
  final ListingType listingType;
  final String description;
  final String ownerName;
  final String ownerPhone;

  String get typeLabel => switch (propertyType) {
    PropertyType.house => 'House',
    PropertyType.land => 'Land',
    PropertyType.flat => 'Flat',
    PropertyType.room => 'Room',
    PropertyType.commercial => 'Commercial',
  };

  String get listingLabel => switch (listingType) {
    ListingType.sale => 'Sale',
    ListingType.rent => 'Rent',
  };
}
