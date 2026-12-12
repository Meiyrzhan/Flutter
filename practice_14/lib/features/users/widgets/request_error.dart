import 'package:material_ui/material_ui.dart';
import 'status_view.dart';

class RequestError extends StatelessWidget {
  const RequestError({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => StatusView(
    icon: Icons.warning_amber_outlined,
    message: 'The requested users could not be accessed.',
    onRetry: onRetry,
  );
}
