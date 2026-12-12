import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() => runApp(ChangeNotifierProvider(
  create: (_) => ItemsModel(FakeRepository())..load(),
  child: const MaterialApp(home: ItemsScreen()),
));

abstract class ItemsRepository {
  Future<List<String>> fetch();
}

class FakeRepository implements ItemsRepository {
  bool failNext = false;
  bool empty = false;

  @override
  Future<List<String>> fetch() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (failNext) {
      failNext = false;
      throw Exception('Fake request failed');
    }
    return empty ? [] : ['One', 'Two', 'Three'];
  }
}

enum LoadState { loading, error, empty, data }

class ItemsModel extends ChangeNotifier {
  ItemsModel(this.repository);
  final ItemsRepository repository;
  LoadState state = LoadState.loading;
  List<String> items = [];
  bool _disposed = false;

  Future<void> load() async {
    state = LoadState.loading;
    notifyListeners();
    try {
      final result = await repository.fetch();
      if (_disposed) return;
      items = result;
      state = items.isEmpty ? LoadState.empty : LoadState.data;
    } catch (_) {
      if (_disposed) return;
      state = LoadState.error;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ItemsModel>();
    final fake = model.repository as FakeRepository;
    final busy = model.state == LoadState.loading;
    return Scaffold(
      appBar: AppBar(title: const Text('Items')),
      body: Column(children: [
        Wrap(children: [
          TextButton(onPressed: busy ? null : () { fake.failNext = true; model.load(); }, child: const Text('Fail')),
          TextButton(onPressed: busy ? null : () { fake.empty = true; model.load(); }, child: const Text('Empty')),
          TextButton(onPressed: busy ? null : () { fake.empty = false; model.load(); }, child: const Text('Data')),
        ]),
        Expanded(child: switch (model.state) {
          LoadState.loading => const Center(child: CircularProgressIndicator()),
          LoadState.error => Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('Request failed'),
            ElevatedButton(onPressed: model.load, child: const Text('Retry')),
          ])),
          LoadState.empty => const Center(child: Text('No items')),
          LoadState.data => ListView(children: model.items.map((item) => ListTile(title: Text(item))).toList()),
        }),
      ]),
    );
  }
}
