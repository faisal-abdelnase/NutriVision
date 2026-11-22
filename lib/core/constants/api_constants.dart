class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://api.medilink.example.com';

  static const String apiVersion = 'v1';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
