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


## Practice 13

The project retains its Practice 12 package name and storage namespace so the earlier tests and data continue to work. The HTTP repository is constructed only in main.dart using the named constructor `HttpUserRepository.withClient`. Demo mode: `flutter run -d linux --dart-define=DEMO_USERS=true` (sign in with a demo account if needed). Normal mode: `flutter run -d linux`.

`tool/check_layers.sh` checks HTTP imports and both Flutter Material and material_ui imports. Run `tool/record_evidence.sh` after formatting and checking the project locally; it appends the real trace to NOTES.md and the actual quality outputs below. No runtime results are prefilled.

### Local quality output

```text
$ flutter analyze
Analyzing practice_13...                                        
No issues found! (ran in 2.5s)
$ dart format .
Formatted 41 files (0 changed) in 0.15 seconds.
$ flutter test
00:00 +0: loading /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_cache_test.dart
00:00 +0: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_cache_test.dart: fresh users survive a repository restart and offline retry
00:00 +1: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_cache_test.dart: no cached users means honest offline error
00:00 +2: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_cache_test.dart: login writes token, headers use it, logout clears it
00:01 +3: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_screen_test.dart: the model supplies the screen with a user list
00:02 +4: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_screen_test.dart: shows the offline view and Retry
00:02 +5: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_screen_test.dart: shows the offline view and Retry
00:02 +6: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/users_screen_test.dart: shows the offline view and Retry
00:03 +7: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_test.dart: nested user JSON round-trips without losing company.bs
00:03 +8: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_test.dart: website may be missing or null
00:03 +9: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_test.dart: phoneDigits keeps only digits and plus
00:03 +10: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_test.dart: incorrect JSON types throw instead of silently converting
00:03 +11: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/lat_trace_test.dart: reproduce numeric lat stack trace
00:04 +12: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: GET list and filtered GET use correct paths and query
00:04 +13: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: GET missing user maps HTTP 404 before parsing the empty body
00:04 +14: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: HTTP 401 and 5xx become typed exceptions
00:04 +15: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: bad JSON and bad field types become BadResponseException
00:04 +16: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: a disconnected network becomes NoConnectionException
00:04 +17: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: POST sends nested JSON and reads the new id
00:04 +18: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: last good list survives a network failure
00:04 +19: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: offline with no cache rethrows
00:04 +20: /home/truth/Desktop/Flutter I/Flutter/practice_13/test/features/users/user_repository_test.dart: numeric lat becomes BadResponseException
00:04 +21: All tests passed!
$ tool/check_layers.sh
```
