import 'package:flutter/material.dart';

import '../data/dummy_properties.dart';
import '../models/property.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import '../widgets/favorite_button.dart';
import '../widgets/fade_in_item.dart';
import '../widgets/property_asset_image.dart';
import '../widgets/property_card.dart';
import '../widgets/section_header.dart';
import 'chat_screen.dart';

class PropertyDetailScreen extends StatefulWidget {
  const PropertyDetailScreen({super.key, required this.property, this.heroTag});

  final Property property;
  final String? heroTag;

  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  int _imageIndex = 0;

  Property get property => widget.property;

  @override
  Widget build(BuildContext context) {
    final similar = dummyProperties
        .where((item) => item.id != property.id)
        .take(3)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Detail'),
        actions: [
          FavoriteButton(propertyId: property.id),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 110),
        children: [
          FadeInItem(
            child: _ImageCarousel(
              property: property,
              imageIndex: _imageIndex,
              heroTag: widget.heroTag,
              onChanged: (index) => setState(() => _imageIndex = index),
            ),
          ),
          const SizedBox(height: 18),
          FadeInItem(
            delay: const Duration(milliseconds: 60),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        property.title,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            color: AppTheme.accentBlue,
                            size: 20,
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              property.location,
                              style: TextStyle(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                _StatusBadge(label: property.listingLabel),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            property.price,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppTheme.primaryGreen,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 20),
          _OverviewCard(property: property),
          const SizedBox(height: 18),
          _FeatureGrid(property: property),
          const SizedBox(height: 22),
          _SectionTitle('Property overview'),
          const SizedBox(height: 8),
          Text(
            property.overview.isEmpty
                ? property.description
                : property.overview,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.5,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 22),
          _MapPreview(property: property),
          const SizedBox(height: 22),
          _OwnerCard(property: property),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Similar properties'),
          const SizedBox(height: 12),
          SizedBox(
            height: 330,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: similar.length,
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final item = similar[index];
                return SizedBox(
                  width: 270,
                  child: PropertyCard(
                    property: item,
                    heroTag: 'similar-${property.id}-${item.id}',
                    onTap: () => Navigator.of(context).pushReplacement(
                      premiumRoute(
                        PropertyDetailScreen(
                          property: item,
                          heroTag: 'similar-${property.id}-${item.id}',
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(18, 8, 18, 18),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call_rounded),
                label: const Text('Call Now'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(
                  context,
                ).push(premiumRoute(ChatScreen(property: property))),
                icon: const Icon(Icons.chat_bubble_outline_rounded),
                label: const Text('Message'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImageCarousel extends StatelessWidget {
  const _ImageCarousel({
    required this.property,
    required this.imageIndex,
    required this.heroTag,
    required this.onChanged,
  });

  final Property property;
  final int imageIndex;
  final String? heroTag;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 260,
          child: PageView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: property.imageAssets.length,
            onPageChanged: onChanged,
            itemBuilder: (context, index) {
              return PropertyAssetImage(
                property: property,
                asset: property.imageAssets[index],
                height: 260,
                borderRadius: BorderRadius.circular(24),
                hero: index == 0,
                heroTag: heroTag,
              );
            },
          ),
        ),
        Positioned(
          right: 14,
          bottom: 14,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.54),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '${imageIndex + 1}/${property.imageAssets.length}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.category_rounded, property.typeLabel),
      (Icons.straighten_rounded, property.area),
      (Icons.visibility_rounded, '${property.views} views'),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: items.map((item) {
            return Expanded(
              child: Column(
                children: [
                  Icon(item.$1, color: AppTheme.primaryGreen),
                  const SizedBox(height: 7),
                  Text(
                    item.$2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    final features = [
      (
        Icons.bed_rounded,
        'Bedroom',
        property.bedrooms == 0 ? 'N/A' : '${property.bedrooms}',
      ),
      (
        Icons.bathtub_rounded,
        'Bathroom',
        property.bathrooms == 0 ? 'N/A' : '${property.bathrooms}',
      ),
      (Icons.local_parking_rounded, 'Parking', property.parking),
      (Icons.add_road_rounded, 'Road access', property.roadAccess),
      (Icons.chair_rounded, 'Furnishing', property.furnishing),
    ];

    return GridView.builder(
      itemCount: features.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2.55,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final item = features[index];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.56),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Icon(item.$1, color: AppTheme.primaryGreen),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.$2,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      item.$3,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppTheme.softBlue, AppTheme.softGreen],
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.map_rounded,
              color: AppTheme.accentBlue,
              size: 34,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Map preview',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  property.location,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OwnerCard extends StatelessWidget {
  const _OwnerCard({required this.property});

  final Property property;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppTheme.softBlue,
              child: Text(
                property.ownerName.substring(0, 1),
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Owner profile',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    property.ownerName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    property.ownerPhone,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              onPressed: () {},
              icon: const Icon(Icons.verified_user_rounded),
              tooltip: 'Verified owner',
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: label == 'Rent' ? AppTheme.softBlue : AppTheme.softGreen,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}
