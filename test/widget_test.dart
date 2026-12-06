import 'package:flutter_test/flutter_test.dart';
import 'package:codenest/main.dart';

void main() {
  testWidgets('CodeNest uygulaması açılıyor', (WidgetTester tester) async {
    await tester.pumpWidget(const CodeNestApp());

    expect(find.byType(CodeNestApp), findsOneWidget);
  });
}