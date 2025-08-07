// core/error/app_exceptions.dart
class AppException implements Exception {
  final String message;
  AppException(this.message);

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException([super.message = 'No Internet Connection']);
}

class ServerException extends AppException {
  ServerException([super.message = 'Server Error']);
}
