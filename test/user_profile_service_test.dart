import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/models/user_profile.dart';
import 'package:gharjagga_com/src/services/user_profile_service.dart';

void main() {
  test('saves edited profile data locally and notifies listeners', () {
    final service = UserProfileService();
    var notifications = 0;
    service.addListener(() => notifications++);

    const profile = UserProfile(
      fullName: 'Prashant Sharma',
      phoneNumber: '9800000000',
      email: 'prashant@example.com',
      city: 'Kathmandu',
    );

    service.save(profile);

    expect(service.profile, profile);
    expect(notifications, 1);
  });
}
