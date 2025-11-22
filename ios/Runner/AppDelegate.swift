import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, ExampleHostApi, BatteryApi {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    ExampleHostApiSetup.setUp(binaryMessenger: controller.binaryMessenger, api: self)
    BatteryApiSetup.setUp(binaryMessenger: controller.binaryMessenger, api: self)
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func getGreeting() throws -> String {
    return "Hello from iOS!"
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
