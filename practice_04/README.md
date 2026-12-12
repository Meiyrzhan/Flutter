# Practice 04 — A Screen That Reacts

A Flutter app with three separate stateful components:

- **Tap card:** Tap to increase the number. Long-press to confirm a reset.
- **Two-way counter:** Increment and decrement, never below zero. Save shows a spinner for 2 seconds, then a SnackBar.
- **Stopwatch:** Start, Stop, and Reset. Its timer is cancelled when the widget is removed.

`HomeScreen` is a `StatelessWidget`, and each component keeps its own state.

## Run on Linux

This download contains the app source. Create the native Flutter files with your installed Flutter SDK before running it:

```bash
cd ~/Desktop/"Flutter I"/Flutter/practice_04
flutter create --project-name practice_04 --platforms=linux .
flutter pub get
flutter run -d linux
```

## Check the submission

```bash
dart format .
flutter analyze
flutter test
```

To meet the screenshot requirement, run the app, tap the first card at least once, start the stopwatch, then capture a screenshot of the app window and save it in this directory as `screenshot.png`. Commit that screenshot alongside the source files to your GitHub repository.

The screenshot must come from the running app, so it is not included in this source archive.
