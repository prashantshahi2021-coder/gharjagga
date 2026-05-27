import 'package:flutter/material.dart';

import '../constants/app_layout.dart';
import '../data/dummy_properties.dart';
import '../models/property.dart';
import '../services/app_services.dart';
import '../utils/app_routes.dart';
import '../widgets/property_card.dart';
import 'property_detail_screen.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: AnimatedBuilder(
        animation: AppServices.favorites,
        builder: (context, _) {
          final saved = dummyProperties
              .where(
                (property) => AppServices.favorites.isFavorite(property.id),
              )
              .toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              AppLayout.bottomNavContentPadding,
            ),
            children: [
              Text(
                'Saved Properties',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              const Text('Man परेको ghar jagga yaha save huncha.'),
              const SizedBox(height: 16),
              if (saved.isEmpty)
                const _SavedEmptyState()
              else
                ...saved.map(
                  (property) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: PropertyCard(
                      property: property,
                      compact: true,
                      heroTag: 'saved-${property.id}',
                      onTap: () => _openDetail(
                        context,
                        property,
                        'saved-${property.id}',
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _openDetail(BuildContext context, Property property, String heroTag) {
    Navigator.of(context).push(
      premiumRoute(PropertyDetailScreen(property: property, heroTag: heroTag)),
    );
  }
}

class _SavedEmptyState extends StatelessWidget {
  const _SavedEmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      ),
      child: const Column(
        children: [
          Icon(Icons.bookmark_add_outlined, size: 44),
          SizedBox(height: 10),
          Text(
            'No saved properties yet',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 4),
          Text('Bookmark tap गरेर property save गर्नुहोस्.'),
        ],
      ),
    );
  }
}
