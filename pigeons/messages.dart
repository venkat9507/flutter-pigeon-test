import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(PigeonOptions(
  dartOut: 'lib/core/pigeon.dart',
  dartOptions: DartOptions(),
  kotlinOut:
      'android/app/src/main/kotlin/com/example/clean_pigeon_app/Pigeon.kt',
  kotlinOptions: KotlinOptions(package: 'com.example.clean_pigeon_app'),
  swiftOut: 'ios/Runner/Pigeon.swift',
  swiftOptions: SwiftOptions(),
))
@HostApi()
abstract class ExampleHostApi {
  String getGreeting();
}

@HostApi()
abstract class BatteryApi {
  int getBatteryLevel();
}
