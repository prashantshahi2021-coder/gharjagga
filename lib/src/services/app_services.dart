import 'app_settings_service.dart';
import 'favorite_service.dart';
import 'user_profile_service.dart';

class AppServices {
  AppServices._();

  static final FavoriteService favorites = FavoriteService();
  static final AppSettingsService settings = AppSettingsService();
  static final UserProfileService profile = UserProfileService();
}
