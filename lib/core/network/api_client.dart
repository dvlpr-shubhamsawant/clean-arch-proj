import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(this.dio);

  Future<Response> post({required String path, dynamic data}) async {
    try {
      final response = await dio.post(path, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> get({required String path}) async {
    try {
      final response = await dio.get(path);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
