import 'package:flutter_test/flutter_test.dart';
import 'package:notes1/main.dart'; // имя пакета из pubspec.yaml

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.pumpWidget(const NotesApp()); // или MyApp, если так назовёшь
    expect(find.text('Home'), findsOneWidget);
  });
}
