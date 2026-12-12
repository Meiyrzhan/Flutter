import 'dart:async';
import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../settings/settings_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _busy = false;
  void _message(String message) {
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _permissionDialog() async {
    final open = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Camera permission required'),
        content: const Text(
          'Camera access was permanently denied. Enable Camera in app settings to take a profile photo. You can still choose a photo from your gallery.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Open settings'),
          ),
        ],
      ),
    );
    if (open == true && mounted) {
      final opened = await openAppSettings();
      if (!opened) _message('Could not open settings.');
    }
  }

  Future<void> _choose(ImageSource source) async {
    if (_busy) return;
    if (source == ImageSource.camera &&
        !(Platform.isAndroid || Platform.isIOS)) {
      _message(
        'Camera permission testing requires Android or iOS. Choose a photo instead.',
      );
      return;
    }
    setState(() => _busy = true);
    final settings = context.read<SettingsModel>();
    try {
      if (source == ImageSource.camera) {
        final status = await Permission.camera.request();
        if (!mounted) return;
        switch (status) {
          case PermissionStatus.granted:
            break;
          case PermissionStatus.permanentlyDenied:
            await _permissionDialog();
            return;
          case PermissionStatus.denied:
            _message(
              'Camera access denied. You can try again or choose a photo.',
            );
            return;
          case PermissionStatus.restricted:
          case PermissionStatus.limited:
          case PermissionStatus.provisional:
            _message('Camera access is restricted or unavailable.');
            return;
        }
      }
      final picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1024,
        imageQuality: 85,
      );
      if (picked == null || !mounted) return;
      final directory = await getApplicationDocumentsDirectory();
      final folder = Directory('${directory.path}/practice_12');
      await folder.create(recursive: true);
      final file = await File(picked.path).copy('${folder.path}/avatar.jpg');
      await FileImage(file).evict();
      if (!mounted) return;
      await settings.setAvatar(file.path);
      if (mounted) setState(() {});
    } on Exception {
      _message('Could not select or save the photo.');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final path = context.watch<SettingsModel>().avatar;
    final file = path == null ? null : File(path);
    final image = file != null && file.existsSync() ? FileImage(file) : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 64,
              backgroundImage: image,
              child: image == null
                  ? const Text('U', style: TextStyle(fontSize: 40))
                  : null,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _busy
                  ? null
                  : () => unawaited(_choose(ImageSource.gallery)),
              icon: const Icon(Icons.photo_library),
              label: const Text('Choose photo'),
            ),
            OutlinedButton.icon(
              onPressed: _busy
                  ? null
                  : () => unawaited(_choose(ImageSource.camera)),
              icon: const Icon(Icons.camera_alt),
              label: const Text('Take photo'),
            ),
          ],
        ),
      ),
    );
  }
}
