# Practice 10 notes

## Level 1: order of events

Prediction before running: `A`, `C`, the first app frame, then about two seconds later `B` and `6 students` (the last two callbacks may change order depending on scheduling).

Actual observed order: **Fill in after running the Level 1 experiment.**

`await Future.delayed(...)` lets Flutter draw while it waits. `sleep(...)` blocks the isolate and delays the first frame.

## Level 2: leaving before the response

Without the `mounted` guards, the error starts with:

`setState() called after dispose()`

Exact first console line: **Copy from your run, including the widget name.**

With the guards back in place, leaving during the two-second delay should not generate this error.

## Level 3: FutureBuilder

With a stored Future, toggling Compact ten times should log only the initial `fetchStudents #1`. When the Future is called inside `build`, every toggle starts another request; request #3 fails.

## Level 4: countdown

Version B with `cancel()` in `dispose`: ticks stop after the screen is closed.

Version B without `cancel()`: ticks continue after leaving; `setState() called after dispose()` occurs.

Version A with `StreamBuilder`: ticks stop when the screen is closed without manual cancellation.

Your observed tick numbers and console messages: **Fill in after running the temporary broken versions.**

## Level 5: save failures

Without awaiting `save`, navigation happens before the request finishes. On failure, the console contains a line like:

`Unhandled Exception: Bad state: server rejected 6`

Exact unhandled-exception line: **Copy from your run.**

With `await`, `on StateError`, and `context.mounted`, a failed save displays a SnackBar and keeps the screen open. The second Save request fails, and multiple rapid presses during one request are ignored.
