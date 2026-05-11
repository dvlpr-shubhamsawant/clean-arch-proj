import 'package:dio/dio.dart';

class DioProvider {
  static Dio getDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://reqres.in/api",
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    return dio;
  }
}
