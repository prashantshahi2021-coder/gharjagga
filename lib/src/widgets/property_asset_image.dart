import 'package:flutter/material.dart';

import '../models/property.dart';
import 'skeleton_box.dart';

class PropertyAssetImage extends StatelessWidget {
  const PropertyAssetImage({
    super.key,
    required this.property,
    required this.asset,
    this.height = 150,
    this.borderRadius = const BorderRadius.all(Radius.circular(18)),
    this.hero = false,
    this.heroTag,
  });

  final Property property;
  final String asset;
  final double height;
  final BorderRadius borderRadius;
  final bool hero;
  final String? heroTag;

  @override
  Widget build(BuildContext context) {
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: Image.asset(
        asset,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded || frame != null) return child;
          return SkeletonBox(
            height: height,
            borderRadius: borderRadius.topLeft.x,
          );
        },
      ),
    );

    if (!hero) return image;

    return Hero(tag: heroTag ?? 'property-image-${property.id}', child: image);
  }
}
