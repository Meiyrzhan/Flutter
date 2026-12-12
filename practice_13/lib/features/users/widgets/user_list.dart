import 'package:material_ui/material_ui.dart';
import '../user.dart';
import 'user_tile.dart';

import 'empty_view.dart';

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
      itemCount: items.isEmpty ? 1 : items.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        if (items.isEmpty) return const EmptyView();
        final user = items[index];
        return UserTile(user: user);
      },
    ),
  );
}
