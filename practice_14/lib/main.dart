import 'dart:async';
import 'package:flutter/foundation.dart';
import 'core/env.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/storage/secure_store.dart';
import 'core/api/api_client.dart';
import 'features/users/users_cache.dart';
import 'features/users/fake_user_repository.dart';
import 'features/auth/auth_model.dart';
import 'features/auth/login_screen.dart';
import 'features/settings/settings_model.dart';
import 'features/users/user_repository.dart';
import 'features/users/users_model.dart';
import 'features/users/users_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = SharedPreferencesAsync();
  final dark = await prefs.getBool('darkMode') ?? false;
  final city = await prefs.getString('cityFilter');
  final avatar = await prefs.getString('avatarPath');
  const store = SecureStore();
  final token = await store.readToken();
  final developerHost = kDebugMode
      ? await prefs.getString('developerHost')
      : null;
  UserRepository createRepository(String host) {
    if (Env.useFakes) {
      return FakeUserRepository();
    }
    return HttpUserRepository.withClient(
      ApiClient.live(store: store, host: host),
      cache: host == Env.defaultHost ? const UsersCache() : null,
    );
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsModel(
            prefs,
            dark: dark,
            city: city,
            avatar: avatar,
            developerHost: developerHost,
          ),
        ),
        ChangeNotifierProvider(create: (_) => AuthModel(store, token)),
      ],
      child: App(createRepository: createRepository),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key, required this.createRepository});
  final UserRepository Function(String host) createRepository;
  @override
  Widget build(BuildContext context) {
    final dark = context.watch<SettingsModel>().dark;
    return MaterialApp(
      title: 'Users',
      debugShowCheckedModeBanner: false,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFC5A42F)),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC5A42F),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: SessionScreen(createRepository: createRepository),
    );
  }
}

class SessionScreen extends StatelessWidget {
  const SessionScreen({super.key, required this.createRepository});
  final UserRepository Function(String host) createRepository;
  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthModel>().signedIn) return const LoginScreen();
    final host = context.select<SettingsModel, String>(
      (settings) => settings.apiHost,
    );
    return ChangeNotifierProvider(
      key: ValueKey(host),
      create: (_) {
        final model = UsersModel(createRepository(host));
        unawaited(model.load());
        return model;
      },
      child: const UsersScreen(),
    );
  }
}
