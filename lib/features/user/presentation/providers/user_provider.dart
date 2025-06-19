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