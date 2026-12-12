# [App name] — a Flutter REST client

[What the app does and who it is for.]

| ![list](docs/list.png) | ![offline](docs/offline.png) |
|---|---|

## Run it

```sh
flutter pub get
flutter run --dart-define=USE_FAKES=true
flutter run --dart-define-from-file=env/prod.json
```

Release APK (arm64): see **Releases** → [actual release tag].

## Architecture

- `features/<name>/` — [verify screen, ChangeNotifier, repository per feature]
- `core/api/` — [verify API client, timeout and exception mapping]
- [verify repository interfaces and fakes]
- [verify preferences, secure storage and file cache]
- `flutter test`: [actual test count and coverage]

## Team

| Area | Owner | Reviewer |
|---|---|---|
| [feature] | [name] | [name] |
