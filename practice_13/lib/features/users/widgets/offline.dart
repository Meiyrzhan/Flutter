import 'package:material_ui/material_ui.dart';
import 'status_view.dart';

class Offline extends StatelessWidget {
  const Offline({super.key, required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) => StatusView(
    icon: Icons.wifi_off,
    message: 'No connection. Check your internet and try again.',
    onRetry: onRetry,
  );
}
