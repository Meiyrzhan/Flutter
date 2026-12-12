# Practice 08 — A Little of Everything

A small reading-list app for the Mobile Development Week 8 recap.

The project contains the six source files required by the assignment: a Dart book model, a stateful list with a filter, a responsive book tile, a detail screen that returns actions, and a validated add-book form.

## Setup

The ZIP supplies the app code, tests, and package settings. Generate the Flutter platform files on your own computer first:

```bash
cd ~/Desktop/"Flutter I"/Flutter
flutter create practice_08
cd practice_08
unzip -o ~/Downloads/Practice_08_solution.zip
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

If the project directory already exists, enter it and run `flutter create .` before extracting the ZIP. The modern `material_ui` package is used because the old `flutter/material.dart` import raises a deprecation notice in the Flutter version used in class.

The console should start with:

```
1220 pages, 4 unread
X — Y, 10 pp.
```

## Screenshots required for GitHub

- `screenshot_list.png`: on the main screen select **Unread**, then resize the app window narrowly enough to show the long title wrapped to two lines (scroll to the last item). Capture the list, filter, and card.
- `screenshot_form.png`: tap the **+** button, leave Title/Author/Pages blank and press **Save**. Capture the three validation messages below those fields. The optional Year field must have no error.

Store both PNG files in the project root and commit them to GitHub with the source code.

The instructions also ask you to test portrait/landscape responsiveness and verify `flutter analyze` reports no issues. The app is intentionally in memory only; data resets after a fresh launch.
