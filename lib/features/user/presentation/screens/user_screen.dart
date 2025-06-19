import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_provider.dart';

class UserScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userFutureProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Usuario')),
      body: userAsync.when(
        data: (user) => Center(child: Text('Nombre: [200m${user.name}\nEmail: ${user.email}[201m')),
        loading: () => Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
} 