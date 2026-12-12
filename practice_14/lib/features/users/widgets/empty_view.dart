import 'package:material_ui/material_ui.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});
  @override
  Widget build(BuildContext context) =>
      const SizedBox(height: 120, child: Center(child: Text('No users')));
}
