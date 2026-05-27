import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/services/favorite_service.dart';

void main() {
  test('toggles favorites and notifies listeners', () {
    final service = FavoriteService();
    var notifications = 0;
    service.addListener(() => notifications++);

    expect(service.isFavorite('home-1'), isFalse);

    service.toggle('home-1');

    expect(service.isFavorite('home-1'), isTrue);
    expect(service.favoriteIds, contains('home-1'));
    expect(notifications, 1);

    service.toggle('home-1');

    expect(service.isFavorite('home-1'), isFalse);
    expect(service.favoriteIds, isEmpty);
    expect(notifications, 2);
  });

  test('clear removes all saved properties', () {
    final service = FavoriteService();

    service.toggle('home-1');
    service.toggle('land-1');
    service.clear();

    expect(service.favoriteIds, isEmpty);
  });
}
