import 'package:flutter_test/flutter_test.dart';
import 'package:gharjagga_com/src/app.dart';

void main() {
  testWidgets('shows gharjagga splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const GharjaggaApp());

    expect(find.text('gharjagga.com'), findsOneWidget);
    expect(find.text('Ghar Jagga khojna sajilo tarika'), findsOneWidget);
  });
}
