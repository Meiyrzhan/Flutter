import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'api/countdown.dart';

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  String _version = 'A';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Countdown')),
      body: Column(
        children: [
          const SizedBox(height: 24),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'A', label: Text('StreamBuilder')),
              ButtonSegment(value: 'B', label: Text('Subscription')),
            ],
            selected: {_version},
            onSelectionChanged: (selection) {
              setState(() => _version = selection.first);
            },
          ),
          const SizedBox(height: 12),
          Text(_version == 'A' ? 'Version A' : 'Version B'),
          Expanded(
            child: _version == 'A'
                ? const _StreamCountdown(key: ValueKey('stream'))
                : const _SubscriptionCountdown(key: ValueKey('subscription')),
          ),
        ],
      ),
    );
  }
}

class _StreamCountdown extends StatefulWidget {
  const _StreamCountdown({super.key});

  @override
  State<_StreamCountdown> createState() => _StreamCountdownState();
}

class _StreamCountdownState extends State<_StreamCountdown> {
  late final Stream<int> _stream = countdown(10);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: _stream,
      builder: (context, snapshot) => Center(
        child: Text(
          '${snapshot.data ?? 10}',
          style: Theme.of(context).textTheme.displayLarge,
        ),
      ),
    );
  }
}

class _SubscriptionCountdown extends StatefulWidget {
  const _SubscriptionCountdown({super.key});

  @override
  State<_SubscriptionCountdown> createState() => _SubscriptionCountdownState();
}

class _SubscriptionCountdownState extends State<_SubscriptionCountdown> {
  int _left = 10;
  late StreamSubscription<int> _sub;

  @override
  void initState() {
    super.initState();
    _sub = countdown(10).listen((i) => setState(() => _left = i));
  }

  @override
  void dispose() {
    unawaited(_sub.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$_left',
        style: Theme.of(context).textTheme.displayLarge,
      ),
    );
  }
}
