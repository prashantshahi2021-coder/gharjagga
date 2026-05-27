import 'package:flutter/material.dart';

import '../models/property.dart';
import '../theme/app_theme.dart';

class PropertyImagePlaceholder extends StatelessWidget {
  const PropertyImagePlaceholder({
    super.key,
    required this.property,
    this.height = 150,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
  });

  final Property property;
  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final icon = switch (property.propertyType) {
      PropertyType.house => Icons.home_rounded,
      PropertyType.land => Icons.landscape_rounded,
      PropertyType.flat => Icons.apartment_rounded,
      PropertyType.room => Icons.meeting_room_rounded,
      PropertyType.commercial => Icons.store_mall_directory_rounded,
    };

    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: const LinearGradient(
          colors: [AppTheme.softGreen, AppTheme.softBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 18,
            bottom: 12,
            child: Icon(
              icon,
              color: AppTheme.primaryGreen.withValues(alpha: 0.28),
              size: 96,
            ),
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: AppTheme.primaryGreen),
                  const SizedBox(width: 8),
                  Text(
                    '${property.typeLabel} photo',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
