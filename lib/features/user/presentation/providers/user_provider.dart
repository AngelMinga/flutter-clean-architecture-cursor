import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/models/user_model.dart';
import '../../data/datasources/user_local_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/usecases/get_user.dart';

final userProvider = Provider((ref) {
  // Implementación del provider de usuario
});

final userFutureProvider = FutureProvider<UserModel>((ref) async {
  final api = ref.read(apiClientProvider);
  final response = await api.get('https://jsonplaceholder.typicode.com/users/1');
  return UserModel.fromJson(response.data);
});

final userRepositoryProvider = Provider((ref) {
  return UserRepositoryImpl(dataSource: UserLocalDataSource());
});

final getUsersProvider = Provider((ref) {
  return GetUsers(ref.read(userRepositoryProvider));
});

final usersProvider = FutureProvider((ref) async {
  final getUsers = ref.read(getUsersProvider);
  return getUsers();
});

final activeUserIdProvider = StateProvider<String?>((ref) => null);

final activeUserProvider = FutureProvider((ref) async {
  final users = await ref.watch(usersProvider.future);
  final activeId = ref.watch(activeUserIdProvider);
  if (activeId != null) {
    return users.firstWhere((u) => u.id == activeId, orElse: () => users.first);
  }
  return users.isNotEmpty ? users.first : null;
}); 