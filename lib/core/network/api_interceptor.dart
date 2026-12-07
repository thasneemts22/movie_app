import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class ApiAuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    
    final queryParams = Map<String, dynamic>.from(options.queryParameters);
    if (!queryParams.containsKey('api_key') && ApiConstants.hasApiKey) {
      queryParams['api_key'] = ApiConstants.apiKey;
    }
    if (!queryParams.containsKey('language')) {
      queryParams['language'] = 'en-US';
    }
    options.queryParameters = queryParams;

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    
    return handler.next(err);
  }
}
