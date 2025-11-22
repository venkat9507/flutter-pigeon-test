import '../domain/battery_repository.dart';
import 'battery_remote_data_source.dart';

class BatteryRepositoryImpl implements BatteryRepository {
  final BatteryRemoteDataSource remoteDataSource;

  BatteryRepositoryImpl({required this.remoteDataSource});

  @override
  Future<int> getBatteryLevel() async {
    return await remoteDataSource.getBatteryLevel();
  }
}
