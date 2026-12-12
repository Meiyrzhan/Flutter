# Practice 2 — Dart Domain Modeling

A terminal-based library catalogue with the five levels specified in the assignment.

## Run

From the `practice_02` project folder:

```bash
dart pub get
dart run lib/week02/main.dart
dart analyze
```

## Files

- `lib/week02/data.dart` — assignment starter data (unchanged)
- `lib/week02/models.dart` — Levels 1 & 2: models, enum, inheritance, mixin
- `lib/week02/catalogue.dart` — Levels 3 & 4: null safety, queries, cached report
- `lib/week02/shelf_state.dart` — Level 5: sealed state, switch patterns, records
- `lib/week02/main.dart` — demonstration program that prints all results

## Note on an inconsistency in the assignment

The assignment requires copying `rawBooks` *exactly*, including `List<Map<String, dynamic>>`, but also states that `dynamic` is allowed only inside `Book.fromJson`'s parameter. Both cannot literally be satisfied. This project preserves the starter data as requested, and uses `dynamic` in no other places besides `Book.fromJson`.

`isOld` uses a threshold of more than 20 years, since the assignment does not specify an age threshold.
