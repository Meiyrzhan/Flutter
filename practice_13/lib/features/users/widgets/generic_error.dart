import 'package:material_ui/material_ui.dart';
import 'status_view.dart';

class GenericError extends StatelessWidget {
  const GenericError({super.key});

  @override
  Widget build(BuildContext context) => const StatusView(
    icon: Icons.error_outline,
    message: 'The server returned unexpected data.',
  );
}
