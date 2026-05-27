import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/constants/app_layout.dart';
import 'package:gharjagga_com/src/screens/search_screen.dart';
import 'package:gharjagga_com/src/theme/app_theme.dart';

void main() {
  testWidgets('search content leaves space for floating bottom navigation', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const SearchScreen()),
    );

    final listView = tester.widget<ListView>(find.byType(ListView).first);
    final padding = listView.padding! as EdgeInsets;

    expect(AppLayout.bottomNavContentPadding, 130);
    expect(padding.bottom, AppLayout.bottomNavContentPadding);
  });
}
