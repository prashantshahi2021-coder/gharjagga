import 'package:flutter/material.dart';

import '../constants/app_layout.dart';
import '../data/dummy_properties.dart';
import '../models/property.dart';
import '../theme/app_theme.dart';
import '../utils/app_routes.dart';
import '../widgets/fade_in_item.dart';
import '../widgets/property_card.dart';
import '../widgets/section_header.dart';
import '../widgets/skeleton_box.dart';
import 'notifications_screen.dart';
import 'property_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _refreshing = false;

  Future<void> _refresh() async {
    setState(() => _refreshing = true);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (mounted) setState(() => _refreshing = false);
  }

  void _openDetail(BuildContext context, Property property, String heroTag) {
    Navigator.of(context).push(
      premiumRoute(PropertyDetailScreen(property: property, heroTag: heroTag)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
                sliver: SliverToBoxAdapter(
                  child: _Header(
                    onNotifications: () => Navigator.of(
                      context,
                    ).push(premiumRoute(const NotificationsScreen())),
                  ),
                ),
              ),
              const SliverPersistentHeader(
                pinned: true,
                delegate: _StickyCategoryHeader(),
              ),
              if (_refreshing)
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    18,
                    10,
                    18,
                    AppLayout.bottomNavContentPadding,
                  ),
                  sliver: SliverToBoxAdapter(child: _SkeletonRow()),
                )
              else ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(
                          title: 'Featured Properties',
                          actionLabel: 'View all',
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 340,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            itemCount: dummyProperties.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 14),
                            itemBuilder: (context, index) {
                              final property = dummyProperties[index];
                              return FadeInItem(
                                delay: Duration(milliseconds: index * 45),
                                child: SizedBox(
                                  width: 280,
                                  child: PropertyCard(
                                    property: property,
                                    heroTag: 'home-featured-${property.id}',
                                    onTap: () => _openDetail(
                                      context,
                                      property,
                                      'home-featured-${property.id}',
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        const SectionHeader(title: 'Near You'),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                  sliver: SliverList.builder(
                    itemCount: dummyProperties.length,
                    itemBuilder: (context, index) {
                      final property = dummyProperties[index];
                      return FadeInItem(
                        delay: Duration(milliseconds: index * 35),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: PropertyCard(
                            property: property,
                            compact: true,
                            heroTag: 'home-near-$index-${property.id}',
                            onTap: () => _openDetail(
                              context,
                              property,
                              'home-near-$index-${property.id}',
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(18, 8, 18, 0),
                  sliver: SliverToBoxAdapter(
                    child: SectionHeader(title: 'Latest Listings'),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    18,
                    10,
                    18,
                    AppLayout.bottomNavContentPadding,
                  ),
                  sliver: SliverList.builder(
                    itemCount: dummyProperties.length,
                    itemBuilder: (context, index) {
                      final property = dummyProperties.reversed.toList()[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: PropertyCard(
                          property: property,
                          compact: true,
                          heroTag: 'home-latest-$index-${property.id}',
                          onTap: () => _openDetail(
                            context,
                            property,
                            'home-latest-$index-${property.id}',
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onNotifications});

  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Namaste',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Aaja kun thau ma ghar jagga herne?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton.filledTonal(
              onPressed: onNotifications,
              icon: const Icon(Icons.notifications_none_rounded),
              tooltip: 'Notifications',
            ),
          ],
        ),
        const SizedBox(height: 16),
        Material(
          elevation: 8,
          shadowColor: Colors.black.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          child: TextField(
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search_rounded),
              hintText: 'Location, price, property type search गर्नुहोस्',
            ),
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          ),
        ),
      ],
    );
  }
}

class _StickyCategoryHeader extends SliverPersistentHeaderDelegate {
  const _StickyCategoryHeader();

  @override
  double get minExtent => 62;

  @override
  double get maxExtent => 62;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final filters = const ['House', 'Land', 'Flat', 'Room', 'Rent', 'Sale'];
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.96),
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selected = index == 0;
          return FilterChip(
            selected: selected,
            label: Text(filters[index]),
            checkmarkColor: Colors.white,
            selectedColor: AppTheme.primaryGreen,
            labelStyle: TextStyle(
              color: selected
                  ? Colors.white
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
            onSelected: (_) {},
          );
        },
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        SkeletonBox(height: 180, borderRadius: 20),
        SizedBox(height: 12),
        SkeletonBox(height: 92, borderRadius: 18),
        SizedBox(height: 12),
        SkeletonBox(height: 92, borderRadius: 18),
      ],
    );
  }
}
