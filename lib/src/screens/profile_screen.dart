import 'package:flutter/material.dart';

import '../constants/app_info.dart';
import '../constants/app_layout.dart';
import '../services/app_services.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import 'edit_profile_screen.dart';
import 'help_support_screen.dart';
import 'privacy_policy_screen.dart';
import 'saved_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppServices.profile,
      builder: (context, _) {
        final profile = AppServices.profile.profile;
        return Scaffold(
          appBar: AppBar(title: const Text('Profile')),
          body: ListView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              AppLayout.bottomNavContentPadding,
            ),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 34,
                        backgroundColor: AppTheme.softGreen,
                        child: Icon(
                          Icons.person_rounded,
                          color: AppTheme.primaryGreen,
                          size: 36,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${profile.city} • ${profile.phoneNumber}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _ProfileGroup(
                children: [
                  _ProfileTile(
                    icon: Icons.edit_rounded,
                    title: 'Edit Profile',
                    subtitle: 'Name, phone, email ra city update गर्नुहोस्',
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const EditProfileScreen())),
                  ),
                  _ProfileTile(
                    icon: Icons.home_work_outlined,
                    title: 'My Listings',
                    subtitle: 'Post gareko property hernuहोस्',
                    onTap: () => _showComingSoon(context, 'My Listings'),
                  ),
                  _ProfileTile(
                    icon: Icons.bookmark_border_rounded,
                    title: 'Saved Properties',
                    subtitle: 'Man परेको listings',
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const SavedScreen())),
                  ),
                  _ProfileTile(
                    icon: Icons.settings_rounded,
                    title: 'Settings',
                    subtitle: 'Theme, language ra permissions',
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const SettingsScreen())),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _ProfileGroup(
                children: [
                  _ProfileTile(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Privacy Policy',
                    subtitle: 'Data use bare simple notes',
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const PrivacyPolicyScreen())),
                  ),
                  _ProfileTile(
                    icon: Icons.support_agent_rounded,
                    title: 'Contact Support',
                    subtitle: 'Help chahiyo bhane sampark गर्नुहोस्',
                    onTap: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const HelpSupportScreen())),
                  ),
                  const _ProfileTile(
                    icon: Icons.verified_rounded,
                    title: 'App Version',
                    subtitle: AppInfo.version,
                    showChevron: false,
                  ),
                  _ProfileTile(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    subtitle: 'Account bata bahira niskinuहोस्',
                    danger: true,
                    onTap: () => _showComingSoon(context, 'Logout'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _showComingSoon(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label future backend ma jodinchha')),
    );
  }
}

class _ProfileGroup extends StatelessWidget {
  const _ProfileGroup({required this.children});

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

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.danger = false,
    this.showChevron = true,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool danger;
  final bool showChevron;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = danger ? Colors.redAccent : AppTheme.accentBlue;
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          subtitle: Text(subtitle),
          trailing: showChevron
              ? const Icon(Icons.chevron_right_rounded)
              : null,
          onTap: onTap,
        ),
        if (showChevron || onTap != null)
          Divider(
            height: 1,
            indent: 72,
            color: Theme.of(context).dividerColor.withValues(alpha: 0.45),
          ),
      ],
    );
  }
}
