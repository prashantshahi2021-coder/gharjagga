import 'package:flutter/foundation.dart';

import '../models/user_profile.dart';

class UserProfileService extends ChangeNotifier {
  UserProfile _profile = const UserProfile(
    fullName: 'Guest User',
    phoneNumber: '+977 98XXXXXXXX',
    email: 'guest@gharjagga.com',
    city: 'Kathmandu',
  );

  UserProfile get profile => _profile;

  void save(UserProfile profile) {
    if (_profile == profile) return;
    _profile = profile;
    notifyListeners();
  }
}
