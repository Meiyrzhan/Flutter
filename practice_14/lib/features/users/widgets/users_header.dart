import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../profile/profile_screen.dart';
import '../../settings/settings_screen.dart';
import '../user.dart';

class UsersHeader extends StatelessWidget implements PreferredSizeWidget {
  const UsersHeader({
    super.key,
    required this.loading,
    required this.onRefresh,
    required this.items,
  });
  final bool loading;
  final Future<void> Function() onRefresh;
  final List<User> items;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) => AppBar(
    title: const Text('Users'),
    actions: [
      IconButton(
        tooltip: 'Refresh',
        icon: const Icon(Icons.refresh),
        onPressed: loading ? null : () => unawaited(onRefresh()),
      ),
      IconButton(
        tooltip: 'Profile',
        icon: const Icon(Icons.account_circle),
        onPressed: () => unawaited(
          Navigator.of(context).push<void>(
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          ),
        ),
      ),
      IconButton(
        tooltip: 'Settings',
        icon: const Icon(Icons.settings),
        onPressed: () => unawaited(
          Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (_) => SettingsScreen(
                cities: items
                    .map((u) => u.address.city)
                    .where((city) => city.isNotEmpty)
                    .toSet()
                    .toList(),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
