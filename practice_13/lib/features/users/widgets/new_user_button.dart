import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../users_model.dart';
import '../new_user_screen.dart';

class NewUserButton extends StatelessWidget {
  const NewUserButton({super.key, required this.model});
  final UsersModel model;
  @override
  Widget build(BuildContext context) => FloatingActionButton.extended(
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
  );
}
