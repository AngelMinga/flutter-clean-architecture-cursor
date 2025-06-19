import '../../domain/repositories/user_repository.dart';
import '../../domain/entities/user.dart';
import '../datasources/user_local_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDataSource dataSource;
  UserRepositoryImpl({required this.dataSource});

  @override
  Future<List<User>> getAllUsers() => dataSource.getAllUsers();

  @override
  Future<User?> getUserById(String id) => dataSource.getUserById(id);
} 