import '../../../core/pigeon.dart';

abstract class HelloRemoteDataSource {
  Future<String> getGreeting();
}

class HelloRemoteDataSourceImpl implements HelloRemoteDataSource {
  final ExampleHostApi _api;

  HelloRemoteDataSourceImpl({ExampleHostApi? api}) : _api = api ?? ExampleHostApi();

  @override
  Future<String> getGreeting() async {
    return await _api.getGreeting();
  }
}
