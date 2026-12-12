# Flutter Practice 9 - Put It High, Subscribe Low

This repository preserves a `lifted` commit for Level 1 and a final provider
implementation for Levels 2-5. The project uses the six books from the handout.

## Start on Ubuntu

After extracting this folder into `~/Desktop/Flutter I/Flutter/`, open a terminal:

```bash
cd ~/Desktop/"Flutter I"/Flutter/practice_09
bash setup.sh
dart format .
flutter analyze
flutter test
flutter run -d linux
```

The setup script creates standard Android and Linux platform files with your
installed Flutter SDK and installs the packages. It does not replace `lib/`.

## Git history

```bash
git log --oneline
# Look for: lifted, then provider
```

## What to submit

1. Add two books on the Books screen and capture `screenshot_books.png`.
2. Open the Cart screen, press `+` once on a row to show ×2, and capture
   `screenshot_cart.png` with the total visible.
3. Follow the rebuild experiment in `NOTES.md` and replace TODO counts
   with observed values. The debug flag is provided so you can compare `watch`
   and `select` without editing the app manually.
4. Commit the screenshots, `NOTES.md`, and generated platform directories,
   then push the repository to GitHub before the next practice lesson.
