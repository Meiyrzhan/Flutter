# Practice 15 local kit

- `templates/README.md`: adapt to the actual Lab 2 repository, without overwriting a good README blindly.
- `templates/CV.md`: draft only; fill and export one page as PDF.
- `templates/INTERVIEW.md`: rehearsal draft; only question 10 and 14 are confirmed by Practice 15. Replace the other questions with the lecture bank and fill in real code paths.
- `templates/NOTES.md`: record real observations and timings.
- `reference/`: optional reference implementations for the three live-coding exercises. Do the timed exercises from empty projects before consulting reference solutions. These examples have not been compiled in the user's Flutter environment.

For each warm-up create a new project in a warmups repository, e.g. `flutter create warmup_01`, then `cd warmup_01` and `flutter pub add material_ui provider` (only material_ui is needed for warmup_03). Use `flutter run -d linux`.

To try the references after the timed attempts, copy the corresponding main.dart into lib/main.dart. For warmup_03 also copy validation.dart into lib/ and validation_test.dart into test/. The generated counter widget test is not valid for the reference apps; remove test/widget_test.dart only if it is still the untouched generated test, and run flutter test for the third reference. The references are not evidence of timed work.

Commit actual warm-up work when each twenty-minute timer ends. Do not publish these draft templates or reference solutions as evidence without filling and verifying them.
