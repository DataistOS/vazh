import 'package:flutter_test/flutter_test.dart';
import 'package:vazh/app/vazh_app.dart';

void main() {
  testWidgets('VazhApp renders workspace screen', (WidgetTester tester) async {
    await tester.pumpWidget(const VazhApp());
    expect(find.byType(VazhApp), findsOneWidget);
  });
}
