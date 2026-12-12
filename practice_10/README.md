# Practice 10: The Data Arrives Later

Flutter lab covering delayed API calls, four UI states, FutureBuilder, streams, and saving errors.

## Run

Create a Flutter project named `practice_10` and replace its `lib/`, `test/`, `pubspec.yaml` and `analysis_options.yaml` with these files.

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

## Check the screens

- **By hand:** Wait two seconds for the list. Tap the refresh icon twice: request #3 displays **Could not load students** and **Retry**. Retry loads the list again.
- **Empty state:** Turn on **Empty API response** on the home screen, then open **By hand**. Wait for **No students yet**. Turn the switch off afterward.
- **FutureBuilder:** Wait for the list, then toggle **Compact** repeatedly. The list changes density but no new fetch is logged. To test an error without altering code, reopen the FutureBuilder screen and tap Retry only if you deliberately change `FakeApi` to always throw for a moment.
- **Countdown:** Switch to **Subscription** and press Back while the number is at 7 or lower. No additional `tick` lines should appear. Repeat with **StreamBuilder**.
- **Save:** Open **By hand**, wait for students, then tap the Save icon. The first save succeeds and returns to the home screen. Reopen **By hand** and save again: the second save fails with **server rejected 6**, and you remain on the screen. The Save button is disabled while the request is in flight.

## Screenshots to commit

- `screenshot_error.png`: **By hand** with **Could not load students** and the **Retry** button visible.
- `screenshot_countdown.png`: **Countdown** with **Subscription** selected, while the countdown is between 9 and 1.

The instructor also wants the console experiments in `NOTES.md`. Add your actual console messages after running the experiments, because they may differ slightly by Flutter version.

Upload the complete Flutter project, the two PNGs, and `NOTES.md` to your GitHub repository before the next practice.
