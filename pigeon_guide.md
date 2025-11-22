# Flutter Pigeon Guide

## How Pigeon Works

Pigeon is a code generation tool for Flutter that makes communication between Flutter and your host platform (Android/iOS) type-safe, easier, and faster.

### The Problem with Standard Platform Channels
Normally, when you use `MethodChannel`, you send raw strings or maps.
- **No Type Safety**: You might send a "string" but the native side expects an "int". You won't know until the app crashes.
- **Boilerplate**: You have to manually parse arguments on both sides (`call.arguments['key']`).
- **Fragile**: Renaming a method string in Dart but forgetting to update it in Kotlin/Swift breaks the app.

### The Pigeon Solution
Pigeon solves this by generating the "glue" code for you.
1.  **Define**: You write a simple Dart abstract class defining the methods you want (e.g., `getGreeting()`).
2.  **Generate**: Pigeon reads this file and generates:
    -   **Dart code**: A class you call from your Flutter app.
    -   **Kotlin/Java code**: An interface you implement in your Android app.
    -   **Swift/Obj-C code**: A protocol you implement in your iOS app.
3.  **Connect**: Under the hood, it still uses `BinaryMessenger` (like MethodChannels) but handles all the serialization and error checking for you.

### Simplified Data Flow
Simply put: **Flutter (Dart) asks for something -> Native (Kotlin/Swift) does the work -> Native returns the result to Flutter.**

**Example Flow:**
1.  **Dart Side**: You call `checkLoginStatus(userId: "123")`.
2.  **Pigeon**: Packages "123" and sends it to Native.
3.  **Native Side**: Receives "123", checks database, returns `true`.
4.  **Pigeon**: Packages `true` and sends it back to Dart.
5.  **Dart Side**: Receives `true`.

---

## Step-by-Step Guide: Manual Implementation

If you want to add a new feature using Pigeon manually, follow these steps:

### 1. Add Dependency
Ensure `pigeon` is in your `dev_dependencies` in `pubspec.yaml`.

```yaml
dev_dependencies:
  pigeon: ^22.6.0 # Check for latest version
```

### 2. Create the Definition File
Create a folder (usually `pigeons/`) and a Dart file (e.g., `user_api.dart`).

```dart
import 'package:pigeon/pigeon.dart';

// 1. Configure where the generated code goes
@ConfigurePigeon(PigeonOptions(
  dartOut: 'lib/core/generated_user_api.dart',
  kotlinOut: 'android/app/src/main/kotlin/com/example/app/UserApi.kt',
  kotlinOptions: KotlinOptions(package: 'com.example.app'),
  swiftOut: 'ios/Runner/UserApi.swift',
))

// 2. Define your data models (optional)
class User {
  String? name;
  int? age;
}

// 3. Define the API methods
@HostApi()
abstract class UserHostApi {
  User getUser(String userId);
  void updateUser(User user);
}
```

### 3. Generate the Code
Run the Pigeon command in your terminal:

```bash
dart run pigeon --input pigeons/user_api.dart
```

*Note: If you use FVM, use `fvm dart run pigeon ...`*

### 4. Implement Android (Kotlin)
Open `android/app/src/main/kotlin/.../MainActivity.kt`.

1.  Implement the generated interface (e.g., `UserHostApi`).
2.  Override `configureFlutterEngine` to set it up.

```kotlin
class MainActivity: FlutterActivity(), UserHostApi {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Wire up the generated setup method
        UserHostApi.setUp(flutterEngine.dartExecutor.binaryMessenger, this)
    }

    // Implement the methods defined in Dart
    override fun getUser(userId: String): User {
        return User(name = "John Doe", age = 30)
    }

    override fun updateUser(user: User) {
        // Save user to database...
        println("Updating user: ${user.name}")
    }
}
```

### 5. Implement iOS (Swift)
Open `ios/Runner/AppDelegate.swift`.

1.  Implement the generated protocol (e.g., `UserHostApi`).
2.  Wire it up in `didFinishLaunchingWithOptions`.

```swift
@main
@objc class AppDelegate: FlutterAppDelegate, UserHostApi {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)

    // Wire up the generated setup method
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    UserHostApiSetup.setUp(binaryMessenger: controller.binaryMessenger, api: self)

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // Implement the methods defined in Dart
  func getUser(userId: String) throws -> User {
      return User(name: "John Doe", age: 30)
  }

  func updateUser(user: User) throws {
      print("Updating user: \(user.name)")
  }
}
```

### 6. Call from Flutter
Now you can use the generated Dart class in your Flutter code.

```dart
import 'core/generated_user_api.dart';

final userApi = UserHostApi();

void fetchUser() async {
  try {
    final user = await userApi.getUser("123");
    print("User: ${user.name}");
  } catch (e) {
    print("Error: $e");
  }
}
```

---

## Practical Example: Battery Level Feature

This project includes a complete implementation of a battery level feature using Pigeon. Here's how it works:

### Definition File

In [pigeons/messages.dart](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/pigeons/messages.dart):

```dart
@HostApi()
abstract class BatteryApi {
  int getBatteryLevel();
}
```

### Generated Code

Running `dart run pigeon --input pigeons/messages.dart` generates:
- **Dart**: `BatteryApi` class in [lib/core/pigeon.dart](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/lib/core/pigeon.dart)
- **Kotlin**: `BatteryApi` interface in [android/.../Pigeon.kt](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/android/app/src/main/kotlin/com/example/clean_pigeon_app/Pigeon.kt)
- **Swift**: `BatteryApi` protocol in [ios/Runner/Pigeon.swift](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/ios/Runner/Pigeon.swift)

### Android Implementation

In [MainActivity.kt](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/android/app/src/main/kotlin/com/example/clean_pigeon_app/MainActivity.kt):

```kotlin
class MainActivity: FlutterActivity(), ExampleHostApi, BatteryApi {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        BatteryApi.setUp(flutterEngine.dartExecutor.binaryMessenger, this)
    }

    override fun getBatteryLevel(): Long {
        val batteryLevel: Int
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            val batteryManager = getSystemService(Context.BATTERY_SERVICE) as BatteryManager
            batteryLevel = batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
        } else {
            val intent = ContextWrapper(applicationContext).registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
            batteryLevel = intent!!.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) * 100 / intent.getIntExtra(BatteryManager.EXTRA_SCALE, -1)
        }
        return batteryLevel.toLong()
    }
}
```

### iOS Implementation

In [AppDelegate.swift](file:///c:/Users/venka/.gemini/antigravity/scratch/flutter%20pigoen/clean_pigeon_app/ios/Runner/AppDelegate.swift):

```swift
@objc class AppDelegate: FlutterAppDelegate, ExampleHostApi, BatteryApi {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    BatteryApiSetup.setUp(binaryMessenger: controller.binaryMessenger, api: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func getBatteryLevel() throws -> Int64 {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true
    let batteryLevel = device.batteryLevel
    
    if batteryLevel < 0 {
      throw PigeonError(code: "UNAVAILABLE", message: "Battery level not available", details: nil)
    }
    
    return Int64(batteryLevel * 100)
  }
}
```

### Flutter Usage (Clean Architecture)

The Flutter side follows Clean Architecture with:

**Domain Layer** (`lib/features/battery/domain/`):
- `battery_repository.dart` - Repository interface
- `get_battery_level_usecase.dart` - Use case

**Data Layer** (`lib/features/battery/data/`):
- `battery_remote_data_source.dart` - Wraps Pigeon API
- `battery_repository_impl.dart` - Repository implementation

**Presentation Layer** (`lib/features/battery/presentation/`):
- `battery_page.dart` - UI page

**Example Usage:**

```dart
// In BatteryRemoteDataSource
import '../../../core/pigeon.dart';

class BatteryRemoteDataSource {
  final BatteryApi _api;
  
  BatteryRemoteDataSource({BatteryApi? api}) : _api = api ?? BatteryApi();
  
  Future<int> getBatteryLevel() async {
    final level = await _api.getBatteryLevel();
    return level;
  }
}
```

### Testing the Feature

1. Run the app: `flutter run`
2. Tap "Check Battery Level" on the home screen
3. Tap the refresh button to fetch battery level
4. The battery percentage displays on screen

**Note**: On Android emulators, you can simulate different battery levels using the emulator controls.

---

## Key Takeaways

1. **Type Safety**: Pigeon ensures type safety across Dart, Kotlin, and Swift
2. **Code Generation**: Eliminates manual platform channel boilerplate
3. **Error Handling**: Built-in error handling with proper exception types
4. **Clean Architecture**: Pigeon integrates seamlessly with Clean Architecture patterns
5. **Maintainability**: Changes to the API definition automatically propagate to all platforms

---

## Common Issues & Solutions

### Issue: "Undefined class 'BatteryApi'"
**Solution**: Make sure you've run `dart run pigeon --input pigeons/messages.dart` to generate the code.

### Issue: Native implementation not called
**Solution**: Verify that you've registered the API in `configureFlutterEngine` (Android) or `didFinishLaunchingWithOptions` (iOS).

### Issue: Hot reload doesn't pick up changes
**Solution**: After regenerating Pigeon code, do a full restart (`flutter run`) instead of hot reload.

---

## Next Steps

To add your own Pigeon API:

1. Add your API definition to `pigeons/messages.dart`
2. Run `dart run pigeon --input pigeons/messages.dart`
3. Implement the interface/protocol in native code
4. Register the API in `MainActivity.kt` and `AppDelegate.swift`
5. Use the generated Dart API in your Flutter code

Happy coding! 🚀
