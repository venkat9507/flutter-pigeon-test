import 'battery_repository.dart';

class GetBatteryLevelUseCase {
  final BatteryRepository repository;

  GetBatteryLevelUseCase({required this.repository});

  Future<int> call() async {
    return await repository.getBatteryLevel();
  }
}
