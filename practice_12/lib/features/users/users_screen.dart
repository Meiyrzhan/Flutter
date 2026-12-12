import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import 'new_user_screen.dart';
import 'user.dart';
import 'user_detail_screen.dart';
import 'users_model.dart';
import '../settings/settings_model.dart';
import '../settings/settings_screen.dart';
import '../profile/profile_screen.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) => Consumer<UsersModel>(
    builder: (context, model, child) {
      final city = context.watch<SettingsModel>().city;
      final filtered = model.items
          .where((u) => city == null || u.address.city == city)
          .toList();
      final content = model.loading
          ? const LoadingView()
          : switch (model.error) {
              null => UserList(items: filtered, onRefresh: model.load),
              NoConnectionException() => Offline(onRetry: model.load),
              NotFoundException() ||
              UnauthorizedException() => RequestError(onRetry: model.load),
              ServerException(:final status) => ServerError(
                status: status,
                onRetry: model.load,
              ),
              BadResponseException() => const GenericError(),
            };

      return Scaffold(
        appBar: AppBar(
          title: const Text('Users'),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              icon: const Icon(Icons.refresh),
              onPressed: model.loading ? null : () => unawaited(model.load()),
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
                      cities: model.items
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
        ),
        body: Column(
          children: [
            if (model.fromCache)
              MaterialBanner(
                content: const Text('Saved data · no connection'),
                actions: [
                  TextButton(
                    onPressed: model.loading
                        ? null
                        : () => unawaited(model.load()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            if (city != null)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text('City: $city'),
              ),
            Expanded(child: content),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            unawaited(
              Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => ChangeNotifierProvider.value(
                    value: model,
                    child: const NewUserScreen(),
                  ),
                ),
              ),
            );
          },
          icon: const Icon(Icons.person_add),
          label: const Text('New user'),
        ),
      );
    },
  );
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

class UserList extends StatelessWidget {
  const UserList({super.key, required this.items, required this.onRefresh});

  final List<User> items;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    onRefresh: onRefresh,
    child: ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 96),
      itemCount: items.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final user = items[index];
        return ListTile(
          title: Text(user.name),
          subtitle: Text('${user.email}\n${user.address.city}'),
          isThreeLine: true,
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            unawaited(
              Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => UserDetailScreen(user: user)),
              ),
            );
          },
        );
      },
    ),
  );
}

class Offline extends StatelessWidget {
  const Offline({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => _StatusView(
    icon: Icons.wifi_off,
    message: 'No connection. Check your internet and try again.',
    onRetry: onRetry,
  );
}

class RequestError extends StatelessWidget {
  const RequestError({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => _StatusView(
    icon: Icons.warning_amber_outlined,
    message: 'The requested users could not be accessed.',
    onRetry: onRetry,
  );
}

class ServerError extends StatelessWidget {
  const ServerError({super.key, required this.status, required this.onRetry});

  final int status;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => _StatusView(
    icon: Icons.cloud_off,
    message: 'Server error ($status). Please try again.',
    onRetry: onRetry,
  );
}

class GenericError extends StatelessWidget {
  const GenericError({super.key});

  @override
  Widget build(BuildContext context) => const _StatusView(
    icon: Icons.error_outline,
    message: 'The server returned unexpected data.',
  );
}

class _StatusView extends StatelessWidget {
  const _StatusView({required this.icon, required this.message, this.onRetry});

  final IconData icon;
  final String message;
  final Future<void> Function()? onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 56),
          const SizedBox(height: 16),
          Text(message, textAlign: TextAlign.center),
          if (onRetry != null) ...[
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {
                final callback = onRetry;
                if (callback != null) unawaited(callback());
              },
              child: const Text('Retry'),
            ),
          ],
        ],
      ),
    ),
  );
}
