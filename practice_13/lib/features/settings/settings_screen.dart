import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../auth/auth_model.dart';
import 'settings_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.cities});
  final List<String> cities;

  Future<void> _logout(BuildContext context) async {
    try {
      await context.read<AuthModel>().logout();
      if (context.mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } on Exception {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not sign out. Try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<SettingsModel>();
    final choices = {...cities, ?model.city}.toList()..sort();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Dark mode'),
            value: model.dark,
            onChanged: (v) => unawaited(model.setDark(v)),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: model.city ?? '',
            decoration: const InputDecoration(labelText: 'City filter'),
            items: [
              const DropdownMenuItem(value: '', child: Text('All cities')),
              for (final city in choices)
                DropdownMenuItem(value: city, child: Text(city)),
            ],
            onChanged: (v) => unawaited(model.setCity(v == '' ? null : v)),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () => unawaited(_logout(context)),
          ),
        ],
      ),
    );
  }
}
