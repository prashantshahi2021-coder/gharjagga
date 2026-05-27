import 'package:flutter/material.dart';

import '../constants/app_info.dart';
import '../constants/app_layout.dart';
import '../services/app_services.dart';
import '../services/app_settings_service.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import 'about_screen.dart';
import 'help_support_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppServices.settings,
      builder: (context, _) {
        final settings = AppServices.settings;
        return Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              AppLayout.bottomNavContentPadding,
            ),
            children: [
              Text(
                'App Settings',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Aafno app experience milाउनुहोस्.',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),
              _SettingsCard(
                children: [
                  SwitchListTile(
                    value: settings.isDarkMode,
                    onChanged: settings.setDarkMode,
                    secondary: const Icon(Icons.dark_mode_rounded),
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Premium dark UI use गर्नुहोस्'),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.translate_rounded),
                            SizedBox(width: 16),
                            Text(
                              'Language',
                              style: TextStyle(fontWeight: FontWeight.w900),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SegmentedButton<AppLanguage>(
                          segments: const [
                            ButtonSegment(
                              value: AppLanguage.english,
                              label: Text('English'),
                            ),
                            ButtonSegment(
                              value: AppLanguage.nepali,
                              label: Text('नेपाली'),
                            ),
                          ],
                          selected: {settings.language},
                          onSelectionChanged: (value) =>
                              settings.setLanguage(value.first),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: settings.notificationsEnabled,
                    onChanged: settings.setNotificationsEnabled,
                    secondary: const Icon(Icons.notifications_active_rounded),
                    title: const Text('Notifications'),
                    subtitle: const Text('New property ra updates paunuहोस्'),
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    value: settings.locationPermissionEnabled,
                    onChanged: settings.setLocationPermissionEnabled,
                    secondary: const Icon(Icons.location_on_rounded),
                    title: const Text('Location permission'),
                    subtitle: const Text('Nearby properties ko lagi UI toggle'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _SettingsCard(
                children: [
                  const ListTile(
                    leading: Icon(Icons.call_rounded),
                    title: Text('Call permission info'),
                    subtitle: Text(
                      'Call button use गर्दा phone app open huna permission chahin सक्छ.',
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.delete_sweep_rounded,
                      color: Colors.redAccent,
                    ),
                    title: const Text('Clear saved properties'),
                    subtitle: const Text(
                      'Saved listings local state bata hataunuहोस्',
                    ),
                    onTap: () {
                      AppServices.favorites.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Saved properties cleared'),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _SettingsCard(
                children: [
                  ListTile(
                    leading: const Icon(Icons.support_agent_rounded),
                    title: const Text('Help & Support'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const HelpSupportScreen())),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.info_outline_rounded),
                    title: const Text('About gharjagga.com'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const AboutScreen())),
                  ),
                  const Divider(height: 1),
                  const ListTile(
                    leading: Icon(
                      Icons.verified_rounded,
                      color: AppTheme.primaryGreen,
                    ),
                    title: Text('App Version'),
                    subtitle: Text(AppInfo.version),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(children: children),
      ),
    );
  }
}
