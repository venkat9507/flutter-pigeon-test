import 'package:flutter/material.dart';
import '../data/battery_remote_data_source.dart';
import '../data/battery_repository_impl.dart';
import '../domain/get_battery_level_usecase.dart';

class BatteryPage extends StatefulWidget {
  const BatteryPage({super.key});

  @override
  State<BatteryPage> createState() => _BatteryPageState();
}

class _BatteryPageState extends State<BatteryPage> {
  String _batteryLevel = 'Tap to check battery level';
  bool _isLoading = false;
  final GetBatteryLevelUseCase _getBatteryLevelUseCase = GetBatteryLevelUseCase(
    repository: BatteryRepositoryImpl(
      remoteDataSource: BatteryRemoteDataSource(),
    ),
  );

  Future<void> _fetchBatteryLevel() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final level = await _getBatteryLevelUseCase();
      setState(() {
        _batteryLevel = '$level%';
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _batteryLevel = 'Error: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Level'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.battery_std,
              size: 100,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : Text(
                    _batteryLevel,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isLoading ? null : _fetchBatteryLevel,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
