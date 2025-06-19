import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/models/user_model.dart';
import '../../data/datasources/user_local_data_source.dart';

final userProvider = Provider((ref) {
  // Implementación del provider de usuario
});

final userFutureProvider = FutureProvider<UserModel>((ref) async {
  final api = ref.read(apiClientProvider);
  final response = await api.get('https://jsonplaceholder.typicode.com/users/1');
  return UserModel.fromJson(response.data);
});

final usersProvider = FutureProvider((ref) async {
  final dataSource = MockUserDataSource();
  return dataSource.getAllUsers();
}); 