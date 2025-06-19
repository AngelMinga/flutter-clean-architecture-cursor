// api_client.dart
// Aquí puedes configurar tu cliente de red (por ejemplo, usando Dio o Http).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApiClient {
  final Dio dio;

  ApiClient({Dio? dio}) : dio = dio ?? Dio();

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) {
    return dio.get(path, queryParameters: queryParameters);
  }

  // Puedes agregar métodos post, put, delete, etc.
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
}); 