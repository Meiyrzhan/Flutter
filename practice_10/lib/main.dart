import 'package:material_ui/material_ui.dart';

import 'api/fake_api.dart';
import 'countdown_screen.dart';
import 'students_future_screen.dart';
import 'students_screen.dart';

void main() {
  runApp(const Practice10App());
}

class Practice10App extends StatelessWidget {
  const Practice10App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practice 10',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FakeApi _byHandApi = FakeApi();
  bool _showEmpty = false;

  void _open(Widget screen) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Practice 10')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('The Data Arrives Later',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () => _open(StudentsScreen(
                    api: _showEmpty ? FakeApi(empty: true) : _byHandApi,
                  )),
                  child: const Text('By hand'),
                ),
                const SizedBox(height: 12),
                FilledButton.tonal(
                  onPressed: () => _open(const StudentsFutureScreen()),
                  child: const Text('FutureBuilder'),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _open(const CountdownScreen()),
                  child: const Text('Countdown'),
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title: const Text('Empty API response'),
                  subtitle: const Text('Try the empty state in By hand'),
                  value: _showEmpty,
                  onChanged: (value) => setState(() => _showEmpty = value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
