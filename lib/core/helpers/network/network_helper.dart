import 'package:dio/dio.dart';

import 'api_const.dart';

class NetworkHelper {
  static late Dio _dio;

  static void initializeDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConst.baseUrl,
        headers: const {
          'Content-Type': 'application/json',
          'Accept-Language': 'en',
        },
      ),
    );
  }

  static Future<Response<dynamic>> postData({
    required String path,
    required Map<String, dynamic> body,
  }) {
    return _dio.post<dynamic>(path, data: body);
  }
}
