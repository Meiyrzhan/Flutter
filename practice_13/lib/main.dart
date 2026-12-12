import 'dart:async';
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
  UserRepository createRepository() {
    if (const bool.fromEnvironment('DEMO_USERS')) {
      return FakeUserRepository();
    }
    return HttpUserRepository.withClient(
      ApiClient.live(store: store),
      cache: const UsersCache(),
    );
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              SettingsModel(prefs, dark: dark, city: city, avatar: avatar),
        ),
        ChangeNotifierProvider(create: (_) => AuthModel(store, token)),
      ],
      child: App(createRepository: createRepository),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key, required this.createRepository});
  final UserRepository Function() createRepository;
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
  final UserRepository Function() createRepository;
  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthModel>().signedIn) return const LoginScreen();
    return ChangeNotifierProvider(
      create: (_) {
        final model = UsersModel(createRepository());
        unawaited(model.load());
        return model;
      },
      child: const UsersScreen(),
    );
  }
}
