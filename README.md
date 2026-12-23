# Flutter Riverpod Architecture

A feature-first starter structure. Use it to begin a new app, or move an
existing app into it one feature at a time.

Needs Flutter 3.47 or newer. Uses Riverpod 3. Runs on Android 9+ and iOS 15+.

## Structure

```plaintext
lib/
├── core/
│   ├── config/              # Edit these for each project
│   │   ├── network/         # Dio client, interceptors, ApiException
│   │   ├── api_config.dart
│   │   ├── app_constant_config.dart
│   │   ├── asset_config.dart
│   │   ├── color_config.dart
│   │   ├── router_config.dart   # The only core file that imports features
│   │   └── theme_config.dart
│   └── global/
│       ├── global_features/ # Session: AuthController, TokenStorage
│       ├── util/
│       └── widgets/
├── features/
│   ├── _demo/               # Copy this folder to start a feature
│   ├── dashboard/
│   ├── sign_in/
│   └── splash/
└── main.dart
```

Each feature has the same parts, and each part uses only the one below it:

| Part | Job |
|---|---|
| `presentation/` | Draws the state. Owns dialogs, snackbars, navigation and `TextEditingController`s. |
| `provider/` | Declares the providers. |
| `controller/` | Holds the state and the actions. Never uses `BuildContext`. |
| `repository/` | Calls the API and throws `ApiException`. |
| `model/` | Request and response classes. |

## Using a controller

```dart
// Controller: build() loads the state, methods change it.
class DemoController extends AsyncNotifier<List<DemoItem>> {
  @override
  Future<List<DemoItem>> build() => ref.watch(demoRepositoryProvider).getItems();

  Future<void> delete(int id) async { ... }
}

// Provider
final demoControllerProvider =
    AsyncNotifierProvider.autoDispose<DemoController, List<DemoItem>>(DemoController.new);
```

In a `ConsumerWidget` or `ConsumerState`:

```dart
final items = ref.watch(demoControllerProvider);           // in build: rebuilds on change
ref.read(demoControllerProvider.notifier).delete(id);      // in callbacks: call a method
ref.listen(demoControllerProvider, (previous, next) {});   // in build: snackbar, navigation
```

Device services follow the same rule: read them through their provider
(`localAuthProvider`, `appPreferencesProvider`, `appDeviceInfoProvider`,
`permissionCheckerProvider`), so tests can replace them.

### Coming from GetX

| GetX | Here |
|---|---|
| `Get.put(C())` / `Get.find<C>()` | `ref.read(cProvider.notifier)` |
| `.obs` and `Obx(() => ...)` | `state = ...` and `ref.watch(cProvider)` |
| `onInit()` | `build()` |
| `onClose()` | `ref.onDispose(...)` inside `build()` |
| `Get.to(...)` / `Get.back()` | `context.push(path)` / `context.pop()` |
| `Get.snackbar(...)` in a controller | Set or throw an error; the screen calls `showMessage(context, errorMessage(e))` |
| `Get.context` | The screen's own `context`; check `mounted` after an `await` |
| `.paddingSymmetric(...)` | `Padding(padding: EdgeInsets.symmetric(...))` |

## Starting a new project

1. Copy the repository. Change `name` in `pubspec.yaml`, and the imports in
   `test/`. Code in `lib/` uses relative imports, so it needs no change.
2. Change the Android `applicationId` and `namespace`, the Kotlin package, and
   the iOS bundle identifier.
3. Set the URLs in `api_config.dart`, then the colors, theme and assets.
4. Call your login API in `SignInRepository.signIn` and return its token. Until
   then, debug builds accept any well-formed email and PIN, and release builds
   refuse to sign in.
5. Replace the `dashboard` feature with your own and update `router_config.dart`.

## Moving an existing project in

The app keeps working between these steps, so do them one at a time.

1. Copy `lib/core/`, the assets it uses, and the packages it needs from
   `pubspec.yaml`.
2. Wrap the app in `ProviderScope`. GetX or Provider can stay in place for now.
3. Send API calls through `dioProvider`, and the session through
   `authControllerProvider`.
4. For each feature, copy `_demo/`, rename it, and move the code across in this
   order: models, repository, controller, screen.
5. Add its route to `router_config.dart`.
6. Remove the old state management package once nothing imports it.

## Commands

```bash
flutter pub get
flutter run --dart-define=BASE_URL=https://api.example.com
flutter analyze
flutter test
```

A signed Android release needs `android/key.properties` with `storeFile`,
`storePassword`, `keyAlias` and `keyPassword`.
