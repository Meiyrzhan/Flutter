import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() => runApp(ChangeNotifierProvider(
  create: (_) => Counter(),
  child: const MaterialApp(home: CounterScreen()),
));

class Counter extends ChangeNotifier {
  int count = 0;
  void increment() {
    count++;
    notifyListeners();
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key, this.second = false});
  final bool second;

  @override
  Widget build(BuildContext context) {
    final count = context.watch<Counter>().count;
    return Scaffold(
      appBar: AppBar(title: Text(second ? 'Second screen' : 'Counter')),
      body: Center(child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$count'),
          ElevatedButton(onPressed: () => context.read<Counter>().increment(), child: const Text('Increment')),
          if (!second)
            ElevatedButton(onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CounterScreen(second: true))), child: const Text('Second screen')),
        ],
      )),
    );
  }
}
