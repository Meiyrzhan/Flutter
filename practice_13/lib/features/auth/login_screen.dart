import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'auth_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _key = GlobalKey<FormState>();
  String _email = '', _password = '';
  bool _busy = false;

  Future<void> _login() async {
    final form = _key.currentState;
    if (_busy || form == null || !form.validate()) return;
    form.save();
    setState(() => _busy = true);
    try {
      await context.read<AuthModel>().login(_email, _password);
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Secure storage unavailable. Check your keyring.'),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sign in')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _key,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Demo login',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const Text(
                'Use a made-up email and password. This is not a real account.',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    RegExp(
                      r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
                    ).hasMatch((v ?? '').trim())
                    ? null
                    : 'Enter a valid email',
                onSaved: (v) => _email = (v ?? '').trim(),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
                validator: (v) =>
                    (v ?? '').length >= 8 ? null : 'At least 8 characters',
                onSaved: (v) => _password = v ?? '',
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _busy ? null : () => unawaited(_login()),
                child: Text(_busy ? 'Signing in…' : 'Sign in'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
