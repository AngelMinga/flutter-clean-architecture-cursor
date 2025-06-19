// user_local_data_source.dart

import '../../../../core/storage/database_helper.dart';
import '../../domain/entities/user.dart';

abstract class UserDataSource {
  Future<List<User>> getAllUsers();
  Future<User?> getUserById(String id);
  Future<void> addUser(User user);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);
}

class UserLocalDataSource implements UserDataSource {
  final dbHelper = DatabaseHelper();

  @override
  Future<List<User>> getAllUsers() async {
    final db = await dbHelper.database;
    final maps = await db.query('users');
    return maps.map((e) => User(
      id: e['id'] as String,
      name: e['name'] as String,
      email: e['email'] as String,
      avatarUrl: e['avatarUrl'] as String,
    )).toList();
  }

  @override
  Future<User?> getUserById(String id) async {
    final db = await dbHelper.database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      final e = maps.first;
      return User(
        id: e['id'] as String,
        name: e['name'] as String,
        email: e['email'] as String,
        avatarUrl: e['avatarUrl'] as String,
      );
    }
    return null;
  }

  @override
  Future<void> addUser(User user) async {
    final db = await dbHelper.database;
    await db.insert('users', {
      'id': user.id,
      'name': user.name,
      'email': user.email,
      'avatarUrl': user.avatarUrl,
    });
  }

  @override
  Future<void> updateUser(User user) async {
    final db = await dbHelper.database;
    await db.update('users', {
      'name': user.name,
      'email': user.email,
      'avatarUrl': user.avatarUrl,
    }, where: 'id = ?', whereArgs: [user.id]);
  }

  @override
  Future<void> deleteUser(String id) async {
    final db = await dbHelper.database;
    await db.delete('users', where: 'id = ?', whereArgs: [id]);
  }
} 