import 'package:flutter_test/flutter_test.dart';
import 'package:profile_screen/main.dart';

void main() {
  testWidgets('shows the profile', (tester) async {
    await tester.pumpWidget(const ProfileApp());
    expect(find.text('My profile'), findsOneWidget);
    expect(find.text('Truth'), findsOneWidget);
    expect(find.text('Flutter I'), findsOneWidget);
  });
}
