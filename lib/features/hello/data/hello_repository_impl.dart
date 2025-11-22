import '../domain/hello_repository.dart';
import 'hello_remote_data_source.dart';

class HelloRepositoryImpl implements HelloRepository {
  final HelloRemoteDataSource remoteDataSource;

  HelloRepositoryImpl({required this.remoteDataSource});

  @override
  Future<String> getGreeting() async {
    return await remoteDataSource.getGreeting();
  }
}
