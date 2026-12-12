# Practice 12 — Survive a Restart

Continues the Practice 11 source and tests. This overlay is intended for a freshly generated Flutter project named practice_12, so previous submissions remain intact. For a course requiring the same GitHub repository, apply/commit the changes in that repository after testing; keep the earlier practice in its own commit/folder as your professor requires.

## Setup on Ubuntu

```bash
sudo apt install libsecret-1-dev libsecret-1-0 libjsoncpp-dev gnome-keyring
cd ~/Desktop/'Flutter I'/Flutter
flutter create practice_12
cd practice_12
unzip -o ~/Downloads/practice_12.zip
python3 tool/configure_platforms.py
flutter pub add shared_preferences flutter_secure_storage path_provider image_picker permission_handler url_launcher
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

If the generated platform files are missing, run `flutter create --platforms=android,ios,linux .` before the configuration script. The script updates the generated manifests and iOS plist in place. iOS builds require macOS/Xcode, and secure storage may require Keychain Sharing capability in Xcode for Runner. If using CocoaPods, ensure the camera permission macro is enabled (script handles a generated Podfile when present).

## Testing

Sign in using a made-up email (student@example.com) and password (password123). Settings: enable dark mode and select a city; quit and reopen. Check that login, theme and filter remain. Restore All cities. Refresh once online, then disable Wi-Fi and click Refresh or restart. Wait for Saved data · no connection and capture screenshot_offline_banner.png. Reconnect and Retry. A Linux keyring must be running/unlocked for secure storage. The application uses demo credentials only.

The Refresh button is included for desktop use; pull-to-refresh is retained on mobile. Profile: Choose photo and restart to check persistence; Take photo must be tested on Android/iOS. On Android 11+, deny camera twice, then tap Take photo again and capture screenshot_permission_dialog.png when the custom dialog appears; use Open settings and check it goes to app settings. Do not substitute a Linux dialog for genuine mobile permission evidence. Run `flutter devices` to check whether an Android device is available; Android SDK setup may be needed.

In DevTools Network, select GET /users and view Request Headers to inspect the demo Authorization header. Do not publish it. The debug-only copy button copies the demo token, not logs. Sign out in Settings and reopen.

```bash
flutter pub outdated
grep -rn 'package:http' lib/
```

The grep should list only api_client.dart and user_repository.dart. Fill the unresolved items in NOTES.md using the actual pub output and manual tests; commit pubspec.lock and the two required screenshots. If testing the no-cache state on Linux, remove only `practice_12/users.json` under the app Documents location after backing it up; on Android clear app data and sign in offline. JSONPlaceholder is a public fake server; newly POSTed users are not permanently stored by it.

Flutter and native device tests could not be executed in the packaging environment. Run the commands above locally.
