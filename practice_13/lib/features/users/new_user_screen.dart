import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_model.dart';

class NewUserScreen extends StatefulWidget {
  const NewUserScreen({super.key});

  @override
  State<NewUserScreen> createState() => _NewUserScreenState();
}

class _NewUserScreenState extends State<NewUserScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _username = '';
  String _email = '';
  bool _saving = false;

  Future<void> _submit() async {
    if (_saving) return;
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    form.save();

    setState(() => _saving = true);
    final draft = User.draft(name: _name, username: _username, email: _email);

    try {
      await context.read<UsersModel>().createUser(draft);
      if (!mounted) return;
      Navigator.of(context).pop();
    } on ApiException catch (error) {
      if (!mounted) return;
      final message = switch (error) {
        ServerException(:final status) => 'Server error ($status).',
        BadResponseException() => 'The server returned invalid data.',
        NoConnectionException() => 'No connection. Try again.',
        NotFoundException() => 'The endpoint was not found.',
        UnauthorizedException() => 'This request was not authorized.',
      };
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('New user')),
    body: Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextFormField(
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Name'),
            validator: (value) => (value ?? '').trim().length < 2
                ? 'Enter at least 2 characters'
                : null,
            onSaved: (value) => _name = (value ?? '').trim(),
          ),
          const SizedBox(height: 16),
          TextFormField(
            decoration: const InputDecoration(labelText: 'Username'),
            validator: (value) => (value ?? '').trim().length < 3
                ? 'Enter at least 3 characters'
                : null,
            onSaved: (value) => _username = (value ?? '').trim(),
          ),
          const SizedBox(height: 16),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
            validator: (value) {
              final email = (value ?? '').trim();
              return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)
                  ? null
                  : 'Enter a valid email';
            },
            onSaved: (value) => _email = (value ?? '').trim(),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : () => unawaited(_submit()),
            child: _saving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
    ),
  );
}
