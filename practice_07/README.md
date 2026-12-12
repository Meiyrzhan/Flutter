# Practice 07 - A Form That Validates Itself

A Flutter sign-up form for Mobile Development Practice 7.

The form asks for a name, email, password, confirmation, group, date of birth and agreement to the rules. Each field validates itself. After a successful sign-up, a summary card replaces the form. It changes from one column to two columns when the card has at least 600 px of space.

## Run

Create a Flutter project and extract the provided ZIP into its root folder (replace files when asked). Then run:

```bash
flutter pub get
dart format .
flutter analyze
flutter test
flutter run -d linux
```

Use an Android device or emulator for the on-screen keyboard check; Linux with a physical keyboard normally does not show a mobile keyboard.

## Check before submission

- With no agreement, Sign up is disabled. Check the box and tap Sign up on an empty form to see the field errors.
- Test the keyboard sequence: Name > Email > Password > Confirm > submit.
- Open the date picker, choose a date, then open it and press Cancel; the previous date should remain.
- Complete the form with valid information and check the summary.
- Resize the desktop window wide enough to show the two-column summary, then choose Start over.

## Required screenshots

Save the following files in the project root before committing:

- `keyboard_open.png` - form focused on Confirm password with a mobile software keyboard open and no overflow stripes. Capture from an Android device or emulator.
- `tablet.png` - the summary displaying two columns in a wide desktop window or tablet emulator.

## Submission

Commit your code and both screenshots to your GitHub repository before the next practice lesson.
