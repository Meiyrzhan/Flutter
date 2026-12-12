import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../core/env.dart';
import 'settings_model.dart';

class DeveloperHostTile extends StatelessWidget {
  const DeveloperHostTile({super.key});

  Future<void> _edit(BuildContext context, SettingsModel model) async {
    var value = model.apiHost;
    final form = GlobalKey<FormState>();
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Developer: API host'),
        content: Form(
          key: form,
          child: TextFormField(
            initialValue: value,
            decoration: const InputDecoration(hintText: Env.defaultHost),
            onChanged: (text) => value = text.trim(),
            validator: (text) {
              final input = (text ?? '').trim();
              final uri = Uri.tryParse('https://$input');
              if (input.isEmpty ||
                  !RegExp(r'^[a-zA-Z0-9.-]+(:[0-9]+)?$').hasMatch(input) ||
                  uri == null ||
                  uri.host.isEmpty) {
                return 'Enter a hostname (optional port)';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, ''),
            child: const Text('Reset'),
          ),
          FilledButton(
            onPressed: () {
              if (form.currentState!.validate()) Navigator.pop(context, value);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && context.mounted) {
      await model.setDeveloperHost(result.isEmpty ? null : result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<SettingsModel>();
    return ListTile(
      title: const Text('Developer: API host'),
      subtitle: Text(model.apiHost),
      onTap: () => unawaited(_edit(context, model)),
    );
  }
}
