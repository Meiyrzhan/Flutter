import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../auth/auth_model.dart';

import 'user.dart';

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({super.key, required this.user});

  final User user;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(user.name)),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ..._contactSection(context),
        ..._addressAndCompany(context),
        if (kDebugMode)
          TextButton(
            onPressed: () => unawaited(_copyToken(context)),
            child: const Text('Copy token to clipboard'),
          ),
      ],
    ),
  );

  List<Widget> _contactSection(BuildContext context) => [
    Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
    const SizedBox(height: 12),
    _detail('ID', '${user.id}'),
    _detail('Username', user.username),
    ListTile(
      title: const Text('Email'),
      subtitle: Text(user.email),
      onTap: () =>
          unawaited(_open(context, Uri(scheme: 'mailto', path: user.email))),
    ),
    ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Phone'),
      subtitle: Text(user.phone.isEmpty ? 'Not provided' : user.phone),
      trailing: const Icon(Icons.phone),
      onTap: user.phoneDigits.isEmpty
          ? null
          : () => unawaited(
              _open(context, Uri(scheme: 'tel', path: user.phoneDigits)),
            ),
    ),
    ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Website'),
      subtitle: Text(user.website ?? 'Not provided'),
      trailing: const Icon(Icons.language),
      onTap: user.website == null || user.website == ''
          ? null
          : () =>
                unawaited(_open(context, Uri.parse('https://${user.website}'))),
    ),
  ];

  List<Widget> _addressAndCompany(BuildContext context) => [
    const Divider(),
    Text('Address', style: Theme.of(context).textTheme.titleLarge),
    _detail('Street', user.address.street),
    _detail('Suite', user.address.suite),
    _detail('City', user.address.city),
    _detail('ZIP code', user.address.zipcode),
    _detail('Latitude', '${user.address.geo.lat}'),
    _detail('Longitude', '${user.address.geo.lng}'),
    const Divider(),
    Text('Company', style: Theme.of(context).textTheme.titleLarge),
    _detail('Name', user.company.name),
    _detail('Catch phrase', user.company.catchPhrase),
    _detail('Business', user.companyBs),
  ];

  Future<void> _open(BuildContext context, Uri uri) async {
    bool opened;
    try {
      opened = await launchUrl(uri);
    } on Exception {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('No app can open this')));
    }
  }

  Future<void> _copyToken(BuildContext context) async {
    final token = await context.read<AuthModel>().readToken();
    if (token == null || !context.mounted) return;
    await Clipboard.setData(ClipboardData(text: token));
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Demo token copied')));
    }
  }

  Widget _detail(String label, String value) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(label),
    subtitle: Text(value.isEmpty ? 'Not provided' : value),
  );
}
