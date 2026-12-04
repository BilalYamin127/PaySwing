# PaySwing

A budget app for people whose income changes every month. Instead of a monthly
budget it shows how much is safe to spend **today**, until the next expected income.

Offline only: no accounts, no network, all data in a local SQLite database.

## Stack

Flutter (stable) · Riverpod 3 with code generation · Drift · go_router · freezed · Material 3

## Run

```bash
flutter pub get
dart run build_runner build
flutter run
```

## Architecture (MVVM, feature-first)

```
lib/
  core/        theme, router, constants, utils, errors, shared widgets
  data/        Drift database (tables, DAOs), models, repository implementations
  domain/      entities and repository interfaces
  features/<feature>/{model,view,viewmodel}
```

Views render state and call ViewModel methods. ViewModels (Riverpod Notifiers)
depend only on repository interfaces. Only repositories touch the database.

Money is stored as integer minor units everywhere (`core/utils/money.dart`).

## Release signing

Create `android/key.properties` (not committed):

```
storePassword=...
keyPassword=...
keyAlias=upload
storeFile=/absolute/path/to/upload-keystore.jks
```

Without it, release builds are signed with the debug key.
