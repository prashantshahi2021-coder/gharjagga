import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/data/dummy_properties.dart';
import 'package:gharjagga_com/src/screens/property_detail_screen.dart';
import 'package:gharjagga_com/src/theme/app_theme.dart';

void main() {
  testWidgets('property detail renders in dark mode on a small phone surface', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.dark,
        home: PropertyDetailScreen(property: dummyProperties.first),
      ),
    );
    await tester.pump();

    expect(find.text('2.5 Storey House'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -520));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Property overview'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
