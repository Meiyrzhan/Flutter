# Practice 05 — A Screen That Never Overflows

This ZIP contains the completed `lib/` files and a replacement widget test.
First create the project in the correct directory, then unpack the ZIP into it.

```bash
mkdir -p ~/Desktop/"Flutter I"/Flutter
cd ~/Desktop/"Flutter I"/Flutter
flutter create --project-name never_overflows practice_05
cd practice_05
unzip -o ~/Downloads/practice_05.zip
flutter pub add material_ui
dart format .
flutter analyze
flutter test
flutter run -d linux
```

The assignment uses the legacy `flutter/material.dart` import. The replacement
`material_ui` import is used here because the legacy library is deprecated in
Flutter 3.47+ and causes an analysis notice on newer Flutter releases.

## Steps you must complete in the running app

1. Temporarily remove `Expanded` around the name/email `Column` in
   `lib/contact_card.dart`. Hot reload and note the `RenderFlex overflowed by N
   pixels on the right` error. Put a comment with your **actual** N directly
   above the `Row` (do not guess it). Restore `Expanded`.
2. Temporarily remove `Expanded` around the `ListView.separated` in
   `lib/contact_list.dart`. Hot reload to observe the unbounded-height error.
   Restore `Expanded`. Optionally try and then remove `shrinkWrap: true`.
3. Temporarily move the badge `Positioned(...)` before `CircleAvatar(...)` in
   the `Stack`'s `children`. Hot reload; capture the result as
   `stack_swapped.png` in the project root, then restore the original order.
4. Save the finished list to `screenshot_light.png` and `screenshot_dark.png`
   in the project root, switching Ubuntu Appearance between light and dark.
5. Run `dart format .` and `flutter analyze` again; add/commit all three
   screenshots alongside the project files to your GitHub repository before
   the next practice lesson.

There are 20 contact cards and **19 dividers**, one between each adjacent pair
(the assignment's “20 dividers between them, none after last” is inconsistent).

The app has no stateful widgets, no setState, no manually set text sizes, and
no hardcoded colors in the cards or list. Change `seed` in `lib/main.dart` to
`Colors.teal` for the color-change test, then restore it if desired.
