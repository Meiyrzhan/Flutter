# Interview preparation

The lecture's exact question bank is not included in Practice 15. Only questions 10 and 14 are identifiable from the assignment. The other questions below are provisional rehearsal topics, not a transcription of the lecture. Replace with the actual bank and verify all code references; star answers after timed practice.

## 1. What is a widget? (provisional)
A widget is an immutable description of part of the UI. In [screen file], widgets describe what the screen displays. Flutter can reuse an existing element when the new widget has a compatible type and key.

## 2. StatelessWidget vs StatefulWidget? (provisional)
A StatelessWidget describes UI without owning mutable State, while a StatefulWidget has a separate State object. In [form screen file], State owns the controllers and other local state. A StatefulWidget itself is still immutable.

## 3. What is BuildContext? (provisional)
BuildContext represents a widget's location in the element tree. In [screen file], it is used to find inherited values or navigate. A context can become invalid after its element is unmounted.

## 4. What is setState? (provisional)
setState marks a State object as needing a rebuild after a synchronous state change. In [screen file], it updates local UI state. It does not directly redraw the entire application.

## 5. What are keys? (provisional)
Keys help Flutter match widgets with elements across rebuilds. In [list screen file], a stable key can identify an item when its position changes. A ValueKey should identify the data rather than its current list index when items can move.

## 6. What is widget lifecycle? (provisional)
The widget lifecycle describes creation, updates and removal of State. In [form file], controllers are created once and disposed when the State is removed. A State can be rebuilt many times without initState running again.

## 7. Future vs Stream? (provisional)
A Future represents one eventual result while a Stream can emit multiple events. In [repository file], an API request returns a Future. A stream subscription may need cancellation when its owner is disposed.

## 8. Why use async and await? (provisional)
Async and await let asynchronous operations be written in sequential-looking code. In [repository file], await is used to get an API response. Await does not automatically move CPU-heavy work to another isolate.

## 9. What is ChangeNotifier? (provisional)
ChangeNotifier lets objects notify registered listeners when state changes. In [model file], notifyListeners updates the listening UI after a model change. It does not decide which particular field changed, so listeners or selectors must manage that granularity.

## 10. watch / read / select
watch listens to a provided value, read gets it without listening, and select listens to a selected part of it. In [actual screen file], I would watch state during build, read a model in button callbacks and select a specific value when useful. select can avoid rebuilding a widget when the selected value stays equal even if the notifier emits a notification.

## 11. What is a repository? (provisional)
A repository provides an interface to data operations without exposing storage or network details to its callers. In [repository file], the model calls the repository rather than making HTTP requests directly. An injectable fake repository allows testing without contacting the real API.

## 12. What is REST? (provisional)
REST is an architectural style for networked systems built around resources and a uniform interface. In [API client file], HTTP requests access resource endpoints. HTTP status codes describe the response outcome independently of the response body's application data.

## 13. How do you handle API errors? (provisional)
API error handling turns transport failures and unsuccessful responses into meaningful application errors. In [API client or model file], those errors are mapped and shown as an error state. Timeouts and invalid JSON need handling even when the server can be reached.

## 14. JSON int vs double
Dart can decode a JSON numeric value as either int or double. In [actual JSON model file], I would read a numeric field as num and use toDouble when the model expects a double. Casting a decoded int directly to double with as double throws a type error instead of converting it.

## 15. What is null safety? (provisional)
Null safety separates nullable types from types that cannot contain null. In [model file], nullable fields can represent absent values. The null assertion operator only checks at runtime and does not make an absent value safe.

## 16. What is local caching? (provisional)
Local caching saves data so it can be reused without fetching it again. In [cache file], stored data can be used when the API is unavailable if that behavior is implemented. A cache can be stale, so freshness and error handling are separate decisions.

## 17. Preferences vs secure storage? (provisional)
Preferences are used for small non-sensitive settings, while secure storage is intended for sensitive values such as tokens. In [storage files], each should be used according to the sensitivity of its data. Secure storage does not make a token safe if it is also printed in logs.

## 18. Unit vs widget tests? (provisional)
A unit test checks a small piece of logic while a widget test checks UI behavior in a Flutter test environment. In [test files], model logic and screen states can be tested separately. Injecting fake dependencies makes tests more deterministic.

## 19. What is dependency injection? (provisional)
Dependency injection supplies an object's dependencies from outside rather than creating them inside it. In [model file], a repository can be provided through the constructor. This allows the same model to work with a fake repository in tests and a real one in production.

## 20. What is an Android release build? (provisional)
A release build is a distribution-oriented build rather than a debug build. In Practice 14, tool/build_release.sh was used to generate the release APKs. An APK must be signed, and an update generally needs a compatible signing identity and version code.

# Three stories

## A bug in five beats — draft based on Practice 03
The Linux application failed to build after I opened the project in a different directory. [My actual first guess.] The CMake error showed that the cached build directory still referred to the original profile_screen directory rather than practice_03. The project was later able to run after the build setup was corrected and dependencies were fetched again. [My actual habit after this problem, for example checking the first error and stale build files before changing app code, if true.]

## A design decision
[Describe a real decision, where it appears in the code, the alternative and its cost.]

## One thing I would do differently
[Describe a specific change you would make in Lab 2, based on what actually happened.]
