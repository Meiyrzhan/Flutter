import 'dart:async';
import 'package:material_ui/material_ui.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({
    super.key,
    required this.loading,
    required this.onRetry,
  });
  final bool loading;
  final Future<void> Function() onRetry;
  @override
  Widget build(BuildContext context) => MaterialBanner(
    content: const Text('Saved data · no connection'),
    actions: [
      TextButton(
        onPressed: loading ? null : () => unawaited(onRetry()),
        child: const Text('Retry'),
      ),
    ],
  );
}
