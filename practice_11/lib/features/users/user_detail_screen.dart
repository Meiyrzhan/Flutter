import 'package:material_ui/material_ui.dart';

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
        Text(user.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        _detail('ID', '${user.id}'),
        _detail('Username', user.username),
        _detail('Email', user.email),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Phone'),
          subtitle: Text(user.phone.isEmpty ? 'Not provided' : user.phone),
          trailing: const Icon(Icons.phone),
          onTap: () {},
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Website'),
          subtitle: Text(user.website ?? 'Not provided'),
          trailing: const Icon(Icons.language),
          onTap: () {},
        ),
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
      ],
    ),
  );

  Widget _detail(String label, String value) => ListTile(
    contentPadding: EdgeInsets.zero,
    title: Text(label),
    subtitle: Text(value.isEmpty ? 'Not provided' : value),
  );
}
