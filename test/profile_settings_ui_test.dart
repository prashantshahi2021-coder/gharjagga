import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/constants/app_info.dart';
import 'package:gharjagga_com/src/screens/profile_screen.dart';
import 'package:gharjagga_com/src/screens/settings_screen.dart';
import 'package:gharjagga_com/src/services/app_services.dart';
import 'package:gharjagga_com/src/theme/app_theme.dart';

void main() {
  tearDown(() {
    AppServices.settings.setDarkMode(false);
  });

  testWidgets('profile shows settings options and app version', (tester) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const ProfileScreen()),
    );

    expect(find.text('Edit Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('App Version'), findsOneWidget);
    expect(find.text(AppInfo.version), findsOneWidget);
  });

  testWidgets('settings dark mode toggle updates app settings state', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: const SettingsScreen(),
      ),
    );

    expect(AppServices.settings.isDarkMode, isFalse);

    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pump();

    expect(AppServices.settings.isDarkMode, isTrue);
    await tester.drag(find.byType(ListView), const Offset(0, -520));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text(AppInfo.version), findsOneWidget);
  });
}
