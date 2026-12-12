import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:practice_11/core/api/api_client.dart';
import 'package:practice_11/features/users/user_repository.dart';
import 'package:practice_11/features/users/users_model.dart';
import 'package:practice_11/features/users/users_screen.dart';
import 'package:provider/provider.dart';

import 'sample_user.dart';

void main() {
  testWidgets('the model supplies the screen with a user list', (tester) async {
    final model = UsersModel(
      UserRepository(
        ApiClient(
          MockClient(
            (_) async => http.Response(jsonEncode([sampleUser()]), 200),
          ),
        ),
      ),
    );

    await tester.pumpWidget(
      ChangeNotifierProvider<UsersModel>.value(
        value: model,
        child: const MaterialApp(home: UsersScreen()),
      ),
    );
    await model.load();
    await tester.pump();

    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.textContaining('Gwenborough'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    model.dispose();
  });
}
