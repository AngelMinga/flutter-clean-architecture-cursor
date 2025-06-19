// exceptions.dart
// Aquí puedes definir tus clases de excepciones personalizadas.

class AppException implements Exception {
  final String message;
  AppException(this.message);

  @override
  String toString() => 'AppException: $message';
} 