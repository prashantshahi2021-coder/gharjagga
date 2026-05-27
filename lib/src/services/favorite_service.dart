import 'package:flutter/foundation.dart';

class FavoriteService extends ChangeNotifier {
  final Set<String> _favoriteIds = <String>{};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  bool isFavorite(String propertyId) => _favoriteIds.contains(propertyId);

  void toggle(String propertyId) {
    if (_favoriteIds.contains(propertyId)) {
      _favoriteIds.remove(propertyId);
    } else {
      _favoriteIds.add(propertyId);
    }
    notifyListeners();
  }

  void clear() {
    if (_favoriteIds.isEmpty) return;
    _favoriteIds.clear();
    notifyListeners();
  }
}
