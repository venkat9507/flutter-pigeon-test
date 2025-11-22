import 'hello_repository.dart';

class GetGreetingUseCase {
  final HelloRepository repository;

  GetGreetingUseCase(this.repository);

  Future<String> call() async {
    return await repository.getGreeting();
  }
}
