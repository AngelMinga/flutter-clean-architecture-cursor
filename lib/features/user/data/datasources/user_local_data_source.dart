// user_local_data_source.dart

import '../../domain/entities/user.dart';

abstract class UserDataSource {
  Future<List<User>> getAllUsers();
  Future<User?> getUserById(String id);
}

class MockUserDataSource implements UserDataSource {
  final List<User> _users = [
    User(
      id: '1',
      name: 'John Doe',
      email: 'john.doe@example.com',
      avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
    ),
    User(
      id: '2',
      name: 'Jane Smith',
      email: 'jane.smith@example.com',
      avatarUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
    ),
    User(
      id: '3',
      name: 'Michael Johnson',
      email: 'michael.johnson@example.com',
      avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg',
    ),
    User(
      id: '4',
      name: 'Emily Davis',
      email: 'emily.davis@example.com',
      avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg',
    ),
  ];

  @override
  Future<List<User>> getAllUsers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _users;
  }

  @override
  Future<User?> getUserById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }
} 