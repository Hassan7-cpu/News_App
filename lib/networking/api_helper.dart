import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:news_app/networking/api_endpoint.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class ApiHelper {
  static Dio? dio;

  static initDio() {
    dio ??= Dio(BaseOptions(baseUrl: ApiEndpoint.baseurl));
    dio!.interceptors.add(PrettyDioLogger());
  }

  static Future<Response?> getrequest({
    required String endpoint,
    Map<String, dynamic>? query,
  }) async {
    try {
      Response response = await dio!.get(
        endpoint,
        queryParameters: query ?? {},
      );
      return response;
    } catch (e) {
      log("GET Request Error: $e");
      return null;
    }
  }
}
