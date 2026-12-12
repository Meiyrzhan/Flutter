# Practice 6: Screens That Lead to Screens

Project name: `screens_lead`  
Folder name: `practice_06`

The app has a student list, a student detail screen, and an edit screen. The
screen routes are defined in `lib/routes.dart`, and the edit screen asks before
discarding an unsaved name.

## Set up on Ubuntu

From `~/Desktop/Flutter I/Flutter`, create a fresh project:

```bash
flutter create --project-name screens_lead practice_06
```

Extract `Practice_06_ready.zip` into the `practice_06` folder, replacing files.
Then run:

```bash
cd ~/Desktop/"Flutter I"/Flutter/practice_06
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

## Required screenshots

1. Open Aida's detail screen, choose Edit, type a different name, press Save,
   then capture the detail screen as `screenshot_detail.png` in the project root.
2. Open Edit again, type a different name, press the back arrow, and capture
   the confirmation dialog as `screenshot_dialog.png` in the project root.

The screenshots must be from the running app. Add them when pushing to GitHub.

## Final checklist

- Eight student rows with automatic app-bar back navigation.
- Student details show group and email.
- Saving a name updates the detail title.
- Named routes use `Routes`; argument-dependent routes use `onGenerateRoute`.
- Unsaved edits show a confirmation dialog on back; unchanged edits do not.
- No manual `BackButton` or `leading` on an app bar.
- `main.dart` is shorter than 40 lines.
