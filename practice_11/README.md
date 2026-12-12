# Practice 11: A Real Server

Flutter users app using JSONPlaceholder, `http`, `provider`, nested JSON models,
sealed API errors and a ten-second network timeout.

## Ubuntu / Linux setup

Create the Flutter scaffold and extract the supplied `practice_11.zip` into it:

```bash
cd ~/Desktop/"Flutter I"/Flutter
flutter create practice_11
cd practice_11
unzip -o ~/Downloads/practice_11.zip
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

The app uses the real `/users` endpoint and loads 10 accounts, with details,
pull to refresh, Retry for network and server errors, and a New user form. POST
returns a user with id 11 and the app inserts it at the top; JSONPlaceholder
**does not persist the POST**, so refresh will load the original 10 again.

The repository is responsible for obtaining user models, and only
`api_client.dart` and `user_repository.dart` import `package:http` inside `lib`.
The app uses `UserRepository.live()` to create the HTTP client in the repository
layer and close it when the model is disposed.

## Manual API diagnostics

```bash
dart run tool/api_check.dart
grep -rn 'package:http' lib/
```

The first command prints the user names, a filtered query result, `not found`
for the 404 case and the assigned POST id 11. The grep must find precisely two
source files.

## Tests and submission evidence

1. Capture the working users list, a user detail page, and the New user form
   if screenshots are needed to demonstrate app functionality.
2. Open Flutter DevTools > Network. With the network active, select a GET
   `/users` request returning 200 and expand the response body. Save the
   screenshot as `screenshot_200.png` in the project root.
3. On a phone or emulator, enable airplane mode and refresh. Record the time
   until the Offline view in `NOTES.md`.
4. Connect the phone/emulator to an active Wi-Fi network or hotspot that has
   no upstream internet, refresh, record the time, and inspect the request in
   DevTools > Network. Save a capture of the request with no status and roughly
   10,000 ms as `screenshot_timeout.png`. Real-world no-internet cases sometimes
   fail immediately instead of timing out: reproduce a stalled route if needed.
5. Restore internet, tap Retry and verify that the list reappears. Submit the
   project to GitHub before the next practice lesson, including `NOTES.md`
   and the two real DevTools screenshots.

On Linux, you can test disconnected network behavior too. However, the practice
sheet explicitly asks to repeat the tests on a real phone or emulator. If Android
support is not installed, that part needs separate setup.

Tests use `MockClient`, so `flutter test` does not require internet access.
