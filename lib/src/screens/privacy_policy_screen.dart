import 'package:flutter/material.dart';

import '../constants/app_layout.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const points = [
      'We collect basic profile information.',
      'We use property data to show listings.',
      'We do not sell user data.',
      'Users can contact support to delete data.',
      'Future Firebase/backend privacy will be updated later.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          18,
          8,
          18,
          AppLayout.bottomNavContentPadding,
        ),
        children: [
          Text(
            'Privacy Policy',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            'Simple privacy notes for gharjagga.com.',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          ...points.map(
            (point) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.check_circle_rounded),
                title: Text(point),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
