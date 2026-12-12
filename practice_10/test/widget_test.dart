import 'package:flutter_test/flutter_test.dart';
import 'package:practice_10/main.dart';

void main() {
  testWidgets('home screen links to all three tasks', (tester) async {
    await tester.pumpWidget(const Practice10App());
    expect(find.text('By hand'), findsOneWidget);
    expect(find.text('FutureBuilder'), findsOneWidget);
    expect(find.text('Countdown'), findsOneWidget);
  });
}
