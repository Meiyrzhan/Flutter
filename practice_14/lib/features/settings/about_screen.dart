import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import '../../core/env.dart';
import 'settings_model.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final Future<PackageInfo> _info = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    final host = context.watch<SettingsModel>().apiHost;
    const mode = kReleaseMode
        ? 'release'
        : kProfileMode
        ? 'profile'
        : 'debug';
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        children: [
          FutureBuilder<PackageInfo>(
            future: _info,
            builder: (context, snapshot) {
              final info = snapshot.data;
              return ListTile(
                title: const Text('Users'),
                subtitle: Text(
                  info != null
                      ? 'Version ${info.version} (${info.buildNumber})'
                      : snapshot.hasError
                      ? 'Version unavailable'
                      : 'Loading…',
                ),
              );
            },
          ),
          const ListTile(title: Text('Build mode'), subtitle: Text(mode)),
          const ListTile(title: Text('Environment'), subtitle: Text(Env.name)),
          ListTile(title: const Text('API host'), subtitle: Text(host)),
          if (host != Env.host)
            const ListTile(
              title: Text('Build-time host'),
              subtitle: Text(Env.host),
            ),
          if (Env.useFakes)
            const ListTile(title: Text('Offline demo (fake users)')),
          ListTile(
            title: const Text('Open source licences'),
            onTap: () =>
                showLicensePage(context: context, applicationName: 'Users'),
          ),
        ],
      ),
    );
  }
}
