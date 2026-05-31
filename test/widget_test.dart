import 'package:flutter_test/flutter_test.dart';
import 'package:activit/main.dart';

void main() {
  testWidgets('Application démarre correctement', (WidgetTester tester) async {
    await tester.pumpWidget(const MonApplication());

    expect(find.text('Streaming App'), findsOneWidget);
  });
}
