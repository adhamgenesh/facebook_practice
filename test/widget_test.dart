import 'package:flutter_test/flutter_test.dart';
import 'package:facebook_practice/main.dart';

void main() {
  testWidgets('Open the demo home and like the Route post', (tester) async {
    await tester.pumpWidget(const PracticeApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Log in'), findsOneWidget);
    await tester.tap(find.text('Explore demo'));
    await tester.pumpAndSettle();

    expect(find.text('facebook'), findsOneWidget);
    expect(find.text('Create story'), findsOneWidget);
    await tester.ensureVisible(find.text('Like'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Like'));
    await tester.pumpAndSettle();
    expect(find.text('👍  1'), findsOneWidget);
  });
}
