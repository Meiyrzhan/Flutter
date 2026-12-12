import 'package:material_ui/material_ui.dart';
import 'status_view.dart';

class ServerError extends StatelessWidget {
  const ServerError({super.key, required this.status, required this.onRetry});

  final int status;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => StatusView(
    icon: Icons.cloud_off,
    message: 'Server error ($status). Please try again.',
    onRetry: onRetry,
  );
}
