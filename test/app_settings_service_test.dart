import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/services/app_settings_service.dart';

void main() {
  test('dark mode toggle changes theme mode and notifies listeners', () {
    final service = AppSettingsService();
    var notifications = 0;
    service.addListener(() => notifications++);

    expect(service.themeMode, ThemeMode.light);

    service.setDarkMode(true);

    expect(service.isDarkMode, isTrue);
    expect(service.themeMode, ThemeMode.dark);
    expect(notifications, 1);

    service.setDarkMode(false);

    expect(service.isDarkMode, isFalse);
    expect(service.themeMode, ThemeMode.light);
    expect(notifications, 2);
  });

  test('language and permission toggles update local app state', () {
    final service = AppSettingsService();

    service.setLanguage(AppLanguage.nepali);
    service.setNotificationsEnabled(false);
    service.setLocationPermissionEnabled(true);

    expect(service.language, AppLanguage.nepali);
    expect(service.notificationsEnabled, isFalse);
    expect(service.locationPermissionEnabled, isTrue);
  });
}
