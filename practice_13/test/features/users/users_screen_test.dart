import '../../fakes/fake_user_repository.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:practice_12/core/api/api_client.dart';
import 'package:practice_12/features/users/user_repository.dart';
import 'package:practice_12/features/users/users_model.dart';
import 'package:practice_12/features/users/users_screen.dart';
import 'package:provider/provider.dart';

import '../../fixtures/sample_user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:practice_12/features/settings/settings_model.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  testWidgets('the model supplies the screen with a user list', (tester) async {
    final model = UsersModel(
      HttpUserRepository.withClient(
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
        child: ChangeNotifierProvider(
          create: (_) => SettingsModel(SharedPreferencesAsync(), dark: false),
          child: const MaterialApp(home: UsersScreen()),
        ),
      ),
    );
    await model.load();
    await tester.pump();

    expect(find.text('Leanne Graham'), findsOneWidget);
    expect(find.textContaining('Gwenborough'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    model.dispose();
  });
  testWidgets('shows the offline view and Retry', (tester) async {
    final model = UsersModel(
      FakeUserRepository(fail: true, delay: const Duration(milliseconds: 100)),
    );
    addTearDown(model.dispose);
    final loading = model.load();
    await tester.pump(const Duration(milliseconds: 100));
    await loading;
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: model),
          ChangeNotifierProvider(
            create: (_) => SettingsModel(SharedPreferencesAsync(), dark: false),
          ),
        ],
        child: const MaterialApp(home: UsersScreen()),
      ),
    );
    expect(find.textContaining('No connection'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump();
    expect(find.textContaining('No connection'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
