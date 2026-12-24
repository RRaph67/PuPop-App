// ApiClient: wrapper Dio dengan konfigurasi baseUrl, timeout, dan
// interceptor Authorization (tanpa hardcoded secret).
import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({String baseUrl = 'https://api.pupop.dev', this.accessToken}) {
    final Dio dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    if (accessToken != null) {
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
            options.headers['Authorization'] = 'Bearer $accessToken';
            handler.next(options);
          },
        ),
      );
    }
    _dio = dio;
  }

  final String? accessToken;
  late final Dio _dio;

  Dio get dio => _dio;
}
