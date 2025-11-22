import '../../../core/pigeon.dart';

class BatteryRemoteDataSource {
  final BatteryApi _api;

  BatteryRemoteDataSource({BatteryApi? api}) : _api = api ?? BatteryApi();

  Future<int> getBatteryLevel() async {
    final level = await _api.getBatteryLevel();
    return level;
  }
}
