import 'package:flutter/material.dart';
import '../data/hello_remote_data_source.dart';
import '../data/hello_repository_impl.dart';
import '../domain/get_greeting_usecase.dart';

class HelloPage extends StatefulWidget {
  const HelloPage({super.key});

  @override
  State<HelloPage> createState() => _HelloPageState();
}

class _HelloPageState extends State<HelloPage> {
  String _greeting = 'Waiting for greeting...';
  final GetGreetingUseCase _getGreetingUseCase = GetGreetingUseCase(
    HelloRepositoryImpl(
      remoteDataSource: HelloRemoteDataSourceImpl(),
    ),
  );

  @override
  void initState() {
    super.initState();
    _fetchGreeting();
  }

  Future<void> _fetchGreeting() async {
    try {
      final greeting = await _getGreetingUseCase();
      setState(() {
        _greeting = greeting;
      });
    } catch (e) {
      setState(() {
        _greeting = 'Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clean Pigeon App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_greeting),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/battery');
              },
              icon: const Icon(Icons.battery_std),
              label: const Text('Check Battery Level'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchGreeting,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
