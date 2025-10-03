import 'package:dio/dio.dart';

class DioProvider {
  static late Dio dio;
  static init() {
    dio = Dio();
  }

  static Future<Response> post(String url, {Object? data}) {
    return dio.post(url, data: data);
  }

  static Future<Response> get(String url, {Object? data}) {
    return dio.get(url);
  }

  static Future<Response> delete(String url, {Object? data}) {
    return dio.delete(url);
  }
}
