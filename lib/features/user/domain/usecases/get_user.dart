import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUsers {
  final UserRepository repository;
  GetUsers(this.repository);

  Future<List<User>> call() => repository.getAllUsers();
}

class GetUserById {
  final UserRepository repository;
  GetUserById(this.repository);

  Future<User?> call(String id) => repository.getUserById(id);
} 