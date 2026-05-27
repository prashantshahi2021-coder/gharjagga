import 'package:flutter/material.dart';

import 'services/app_services.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class GharjaggaApp extends StatelessWidget {
  const GharjaggaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppServices.settings,
      builder: (context, _) {
        return MaterialApp(
          title: 'gharjagga.com',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: AppServices.settings.themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
