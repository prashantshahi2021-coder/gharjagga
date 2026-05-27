import 'package:flutter/material.dart';

enum AppNotificationType { nearby, priceDrop, listingView, approved }

class AppNotification {
  const AppNotification({
    required this.type,
    required this.title,
    required this.message,
    required this.timeLabel,
  });

  final AppNotificationType type;
  final String title;
  final String message;
  final String timeLabel;

  IconData get icon => switch (type) {
    AppNotificationType.nearby => Icons.near_me_rounded,
    AppNotificationType.priceDrop => Icons.trending_down_rounded,
    AppNotificationType.listingView => Icons.visibility_rounded,
    AppNotificationType.approved => Icons.verified_rounded,
  };
}
