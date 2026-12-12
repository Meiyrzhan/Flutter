# Practice 12 — Survive a Restart

## Package verdicts

Pub.dev review (25 November 2026; release months approximate where the site gives relative dates). All six have issue trackers and recently published releases; exact open-issue counts and recent commit comparisons were not independently checked, so record those after visiting each repository's Issues and Commits pages.

- [shared_preferences](https://pub.dev/packages/shared_preferences): verified flutter.dev publisher, October 2026 (2.5.6), Android/iOS/Linux/macOS/Web/Windows, 160 points, Flutter and federated platform implementations, BSD-3-Clause; active release but issue/commit comparison pending.
- [flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage): verified publisher steenbakker.dev, approximately September 2026 (11.2.0), Android/iOS/Linux/macOS/Web/Windows, 160 points, Flutter/meta and platform implementations, BSD-3-Clause; active release but issue/commit comparison pending.
- [path_provider](https://pub.dev/packages/path_provider): verified flutter.dev, approximately June 2026 (2.1.6), Android/iOS/Linux/macOS/Windows, 160 points, Flutter and platform implementations, BSD-3-Clause; issue/commit comparison pending.
- [image_picker](https://pub.dev/packages/image_picker): verified flutter.dev, October 2026 (1.2.4), Android/iOS/Linux/macOS/Web/Windows, 160 points, Flutter and federated image picker implementations, Apache-2.0/BSD-3-Clause; active release but issue/commit comparison pending (desktop camera requires an additional delegate).
- [permission_handler](https://pub.dev/packages/permission_handler): verified baseflow.com, approximately September 2026 (13.0.2), Android/iOS/Web/Windows, 160 points, Flutter/meta and platform implementations, MIT; active release but issue/commit comparison pending (no Linux permission implementation).
- [url_launcher](https://pub.dev/packages/url_launcher): verified flutter.dev, October 2026 (6.3.3), Android/iOS/Linux/macOS/Web/Windows, 160 points, Flutter and federated platform implementations, BSD-3-Clause; active release but issue/commit comparison pending.

## Versions

`http: ^1.2.0` accepts stable versions >=1.2.0 and <2.0.0, including 1.2.0, 1.6.0 and other 1.x versions at least 1.2.0; it refuses 1.1.9 and 2.0.0. Exact `1.2.0` accepts only that version. The lockfile records the exact resolved dependencies so app builds use reproducible versions. Commit pubspec.lock.

- Resolved http version in pubspec.lock: [fill after pub get]
- `flutter pub outdated`: [fill package, current, resolvable/latest, reason for constraint]
- Exact-pin experiment: [run locally, restore caret]

## Storage

Preferences store non-secret settings. Legacy Android SharedPreferences stores XML in app-private storage; the default SharedPreferencesAsync backend uses DataStore Preferences instead, and iOS uses NSUserDefaults/plist. These are not secure token storage. A privileged/rooted process, certain backups or a debugging connection with suitable access could expose the contents; ordinary apps cannot normally read another app's private data. Secure storage uses the OS's protected storage (Keychain / Android Keystore-backed encryption / Linux Secret Service). iOS Keychain items may survive uninstall and reinstall; Android keys tied to the device credential or biometric settings may become invalid when the lock screen is removed or changed, depending on key configuration. Never print tokens or store them in ordinary preferences. This is a fake login, not real authentication.

The list lives in a practice_12 subdirectory of Application Documents as users.json. The folder is namespaced because Linux Documents can be shared across applications. Temporary storage can be cleared by the OS; Documents is used for persistence. The avatar is copied into Documents and its path is stored in preferences.

## Permission answers

On modern Android (11+) denying twice can cause later requests to be permanently denied; the app shows its own dialog and offers Open settings. On iOS the first denial generally prevents the system prompt from appearing again; users must change it in Settings. The additional Photos state is limited access (selected photos only); restricted can also mean parental/device policy. Canceling the picker returns null, which is handled. Desktop Linux has no mobile permission dialog: the camera button explains this and gallery selection is available.

## Local verification (fill in after testing)

- Settings and city after restart:
- Login persists and sign-out removes token:
- Authorization header seen in DevTools (do not share real credentials):
- Offline cached list and Retry:
- Cold offline without saved cache:
- Avatar persists after restart:
- Android camera denial / permanently denied / Open settings:
- Links:
- `flutter analyze` and `flutter test`:

Required evidence: screenshot_offline_banner.png and screenshot_permission_dialog.png. Commit genuine screenshots, not mockups.


# Practice 13

## Repository seam

Before injection, I could not arrange a failing fake repository because the model itself would choose the implementation. Constructor injection allows the test to supply that dependency.

## Widgets

A separate widget can be const and has its own element/rebuild scope. It appears by name in DevTools and can be pumped independently in a widget test.

## Numeric latitude

User 1 has a numeric `address.geo.lat` (-37.3159) in the deliberately malformed copy. The API contract expects a String. Geo.fromJson is the correct place to reject the type, but the repository is the correct place to translate that failure into BadResponseException so the model and screen receive a domain error.

Run `tool/record_evidence.sh` to append the actual trace and quality output. Review the trace's message, first Geo.fromJson frame (line and column), and asynchronous path to UsersModel.load. The trace must come from the actual local Dart runtime, not a guessed stack.

### Recorded latitude trace

```text
Shell: TRACE START
Shell: type 'double' is not a subtype of type 'String' in type cast
Shell: #0      new Geo.fromJson (package:practice_12/features/users/geo.dart:8:35)
Shell: #1      new Address.fromJson (package:practice_12/features/users/address.dart:23:14)
Shell: #2      new User.fromJson (package:practice_12/features/users/user.dart:39:24)
Shell: #3      BrokenRepository.getAll (file:///home/truth/Desktop/Flutter%20I/Flutter/practice_13/test/features/users/lat_trace_test.dart:18:26)
Shell: <asynchronous suspension>
Shell: #4      UsersModel.load (package:practice_12/features/users/users_model.dart:23:22)
Shell: <asynchronous suspension>
Shell: #5      main.<anonymous closure> (file:///home/truth/Desktop/Flutter%20I/Flutter/practice_13/test/features/users/lat_trace_test.dart:27:7)
Shell: <asynchronous suspension>
Shell: #6      Declarer.test.<anonymous closure>.<anonymous closure> (package:test_api/src/backend/declarer.dart:253:15)
Shell: <asynchronous suspension>
Shell: #7      Declarer.test.<anonymous closure> (package:test_api/src/backend/declarer.dart:250:11)
Shell: <asynchronous suspension>
Shell: #8      Invoker._waitForOutstandingCallbacks.<anonymous closure> (package:test_api/src/backend/invoker.dart:318:9)
Shell: <asynchronous suspension>
Shell: 
Shell: TRACE END
```

First relevant frame: Shell: #0      new Geo.fromJson (package:practice_12/features/users/geo.dart:8:35)

Path: Shell: #4      UsersModel.load (package:practice_12/features/users/users_model.dart:23:22)

