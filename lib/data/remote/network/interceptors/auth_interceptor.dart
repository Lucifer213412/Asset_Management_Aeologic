
import 'package:dio/dio.dart';

class AuthTokenInterceptor extends Interceptor {
  final Dio dio;

  AuthTokenInterceptor(this.dio);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
  //  AppLogger.log("onRequest: ${options.data}");
    if (options.headers['requires-token'] == 'false') {
      options.headers.remove('requiresToken'); //remove the auxiliary header
      return handler.next(options);
    }
    //
    var accessToken = "";

    ///Preferences.accessToken();
    options.headers.addAll({'authorization': 'Bearer $accessToken'});
    return handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    return handler.next(response);
  }
}
