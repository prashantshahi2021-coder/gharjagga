import 'package:flutter/material.dart';

import '../constants/app_layout.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import 'post_success_screen.dart';

class PostPropertyScreen extends StatelessWidget {
  const PostPropertyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post Property')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          18,
          8,
          18,
          AppLayout.bottomNavContentPadding,
        ),
        children: [
          Text(
            'Afno property post गर्नुहोस्',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Basic details halnuहोस्. Firebase pachi photo upload/auth jodna sajilo huncha.',
          ),
          const SizedBox(height: 20),
          const _LabeledField(
            label: 'Property title',
            hint: 'e.g. 2.5 Storey House',
          ),
          const _DropdownLike(
            label: 'Property type',
            value: 'House',
            options: ['House', 'Land', 'Flat', 'Room', 'Commercial'],
          ),
          const _DropdownLike(
            label: 'Sale/Rent',
            value: 'Sale',
            options: ['Sale', 'Rent'],
          ),
          const _LabeledField(
            label: 'Location',
            hint: 'e.g. Budhanilkantha, Kathmandu',
          ),
          const _LabeledField(label: 'Price', hint: 'e.g. Rs. 2.8 Cr'),
          const _LabeledField(label: 'Area', hint: 'e.g. 4 Aana / 2BHK'),
          const _LabeledField(
            label: 'Description',
            hint: 'Property ko details लेख्नुहोस्',
            maxLines: 4,
          ),
          const SizedBox(height: 6),
          Text(
            'Upload photos',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Container(
            height: 138,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FB),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  color: AppTheme.accentBlue,
                  size: 40,
                ),
                SizedBox(height: 8),
                Text('Photo upload placeholder'),
                Text(
                  'Tap to add photos',
                  style: TextStyle(color: Colors.black45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(
              context,
            ).push(premiumRoute(const PostSuccessScreen())),
            icon: const Icon(Icons.publish_rounded),
            label: const Text('Post Property'),
          ),
        ],
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.hint,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          TextField(
            maxLines: maxLines,
            decoration: InputDecoration(hintText: hint),
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          ),
        ],
      ),
    );
  }
}

class _DropdownLike extends StatelessWidget {
  const _DropdownLike({
    required this.label,
    required this.value,
    required this.options,
  });

  final String label;
  final String value;
  final List<String> options;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: value,
            items: options
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (_) {},
            decoration: const InputDecoration(),
          ),
        ],
      ),
    );
  }
}
