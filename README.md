# Flutter Pigeon Test

A Flutter project demonstrating **type-safe platform channel communication** using [Pigeon](https://pub.dev/packages/pigeon) with **Clean Architecture** principles.

## 🎯 What This Project Demonstrates

This project showcases how to use Flutter Pigeon to communicate with native Android (Kotlin) and iOS (Swift) platforms in a type-safe manner, following Clean Architecture patterns.

### Features Implemented

1. **Greeting Feature** - Simple example showing basic Pigeon usage
2. **Battery Level Feature** - Practical example retrieving device battery percentage

## 🏗️ Architecture

The project follows **Clean Architecture** with three distinct layers:

```
lib/
├── core/
│   └── pigeon.dart              # Generated Pigeon code
├── features/
│   ├── hello/                   # Greeting feature
│   │   ├── domain/              # Business logic
│   │   ├── data/                # Data sources & repositories
│   │   └── presentation/        # UI
│   └── battery/                 # Battery level feature
│       ├── domain/
│       ├── data/
│       └── presentation/
└── main.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.6.0 or higher)
- Android Studio / Xcode
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/venkat9507/flutter-pigeon-test.git
cd flutter-pigeon-test
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📱 Features

### Battery Level Feature

Demonstrates platform-specific battery information retrieval:

- **Android**: Uses `BatteryManager` API
- **iOS**: Uses `UIDevice` API
- **Flutter**: Clean Architecture implementation

**How to use:**
1. Launch the app
2. Tap "Check Battery Level" button
3. Tap the refresh button to fetch current battery level

### Greeting Feature

Simple example showing basic Pigeon communication:
- Returns platform-specific greeting message
- Demonstrates minimal Pigeon setup

## 🔧 How Pigeon Works

Pigeon generates type-safe code for platform channels:

1. **Define API** in `pigeons/messages.dart`
2. **Generate code** using `dart run pigeon --input pigeons/messages.dart`
3. **Implement** native interfaces in Kotlin/Swift
4. **Use** generated Dart API in Flutter

### Example: Battery API

**Definition** (`pigeons/messages.dart`):
```dart
@HostApi()
abstract class BatteryApi {
  int getBatteryLevel();
}
```

**Android Implementation** (`MainActivity.kt`):
```kotlin
override fun getBatteryLevel(): Long {
    val batteryManager = getSystemService(Context.BATTERY_SERVICE) as BatteryManager
    return batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY).toLong()
}
```

**iOS Implementation** (`AppDelegate.swift`):
```swift
func getBatteryLevel() throws -> Int64 {
    let device = UIDevice.current
    device.isBatteryMonitoringEnabled = true
    return Int64(device.batteryLevel * 100)
}
```

**Flutter Usage**:
```dart
final batteryApi = BatteryApi();
final level = await batteryApi.getBatteryLevel();
```

## 📚 Documentation

- [pigeon_guide.md](pigeon_guide.md) - Comprehensive guide on using Pigeon
- [Pigeon Package](https://pub.dev/packages/pigeon) - Official documentation

## 🛠️ Adding New Features

To add a new Pigeon API:

1. Add API definition to `pigeons/messages.dart`
2. Run code generation: `dart run pigeon --input pigeons/messages.dart`
3. Implement interface in `MainActivity.kt` (Android)
4. Implement protocol in `AppDelegate.swift` (iOS)
5. Register API in `configureFlutterEngine` / `didFinishLaunchingWithOptions`
6. Use generated API in Flutter

See [pigeon_guide.md](pigeon_guide.md) for detailed instructions.

## 🧪 Testing

### Android
```bash
flutter run -d <android-device-id>
```

### iOS
```bash
flutter run -d <ios-device-id>
```

**Note**: Battery level can be simulated in Android emulator using emulator controls.

## 📂 Project Structure

```
clean_pigeon_app/
├── android/                     # Android native code
│   └── app/src/main/kotlin/
│       └── MainActivity.kt      # Android implementations
├── ios/                         # iOS native code
│   └── Runner/
│       └── AppDelegate.swift    # iOS implementations
├── lib/                         # Flutter code
│   ├── core/
│   │   └── pigeon.dart         # Generated Pigeon code
│   └── features/               # Feature modules
├── pigeons/                     # Pigeon definitions
│   └── messages.dart           # API definitions
└── pigeon_guide.md             # Comprehensive guide

```

## 🎓 Key Learnings

- **Type Safety**: Pigeon ensures compile-time type checking across platforms
- **Code Generation**: Eliminates boilerplate platform channel code
- **Clean Architecture**: Separates concerns for better maintainability
- **Error Handling**: Built-in error handling mechanisms
- **Platform Integration**: Seamless native code integration

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests

## 📄 License

This project is open source and available under the MIT License.

## 👤 Author

**Venkat**
- GitHub: [@venkat9507](https://github.com/venkat9507)

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Pigeon package maintainers
- Clean Architecture principles by Robert C. Martin

---

**Happy Coding!** 🚀

For questions or issues, please open an issue on GitHub.
