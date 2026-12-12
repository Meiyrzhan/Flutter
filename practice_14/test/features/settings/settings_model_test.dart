import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:users_app/core/env.dart';
import 'package:users_app/features/settings/settings_model.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test('debug host persists and resets to build-time host', () async {
    final prefs = SharedPreferencesAsync();
    final model = SettingsModel(prefs, dark: false);
    addTearDown(model.dispose);
    expect(model.apiHost, Env.host);
    await model.setDeveloperHost('example.invalid');
    expect(model.apiHost, 'example.invalid');
    final restored = SettingsModel(
      prefs,
      dark: false,
      developerHost: await prefs.getString('developerHost'),
    );
    addTearDown(restored.dispose);
    expect(restored.apiHost, 'example.invalid');
    await restored.setDeveloperHost(null);
    expect(restored.apiHost, Env.host);
    expect(await prefs.getString('developerHost'), isNull);
  });
}
