import 'package:flutter/material.dart';

enum AppLanguage { english, nepali }

class AppSettingsService extends ChangeNotifier {
  bool _isDarkMode = false;
  AppLanguage _language = AppLanguage.english;
  bool _notificationsEnabled = true;
  bool _locationPermissionEnabled = false;

  bool get isDarkMode => _isDarkMode;
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  AppLanguage get language => _language;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get locationPermissionEnabled => _locationPermissionEnabled;

  void setDarkMode(bool value) {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    notifyListeners();
  }

  void setLanguage(AppLanguage value) {
    if (_language == value) return;
    _language = value;
    notifyListeners();
  }

  void setNotificationsEnabled(bool value) {
    if (_notificationsEnabled == value) return;
    _notificationsEnabled = value;
    notifyListeners();
  }

  void setLocationPermissionEnabled(bool value) {
    if (_locationPermissionEnabled == value) return;
    _locationPermissionEnabled = value;
    notifyListeners();
  }
}
