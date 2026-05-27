import '../models/app_notification.dart';

const dummyNotifications = [
  AppNotification(
    type: AppNotificationType.nearby,
    title: 'New property nearby',
    message: 'Baneshwor najik naya 2BHK flat listed cha.',
    timeLabel: '5 min ago',
  ),
  AppNotification(
    type: AppNotificationType.priceDrop,
    title: 'Price dropped',
    message: 'Tikathali land ko price update bhayo.',
    timeLabel: '1 hour ago',
  ),
  AppNotification(
    type: AppNotificationType.listingView,
    title: 'Someone viewed your listing',
    message: 'Aaja 12 jana le tapai ko property here.',
    timeLabel: 'Today',
  ),
  AppNotification(
    type: AppNotificationType.approved,
    title: 'Property approved',
    message: 'Tapai ko listing gharjagga.com ma live bhayo.',
    timeLabel: 'Yesterday',
  ),
];
