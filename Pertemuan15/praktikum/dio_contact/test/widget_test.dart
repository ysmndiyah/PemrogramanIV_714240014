import 'package:flutter_test/flutter_test.dart';
import 'package:dio_contact/main.dart';

void main() {
  testWidgets('Contacts API app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Contacts API'), findsOneWidget);
    expect(find.text('POST'), findsOneWidget);
    expect(find.text('Refresh Data'), findsOneWidget);
  });
}
