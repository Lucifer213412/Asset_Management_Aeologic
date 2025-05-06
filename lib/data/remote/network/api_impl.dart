// import 'dart:convert';
// import 'dart:io';
// import 'package:dio/dio.dart';
import 'api_services.dart';

class ApiImpl extends ApiServices {
  //late DioClient _dio;

  ApiImpl() {
    // var dio = Dio(BaseOptions(
    //   baseUrl: ApiUrlsConstant.baseUrl,
    // ));
    // _dio = DioClient(ApiUrlsConstant.baseUrl, dio,
    //   );
  }

  // final Dio dio = Dio(BaseOptions(
  //   baseUrl: ApiUrlsConstant.baseUrl,
  //   receiveDataWhenStatusError: true,
  //   // validateStatus: (status) {
  //   //   return status! <= 500;
  //   // }
  // ));
  // final Dio dioMt = Dio(BaseOptions(
  //   baseUrl: "https://api-tawasul.aeologic.in/api/mt-close",
  //   receiveDataWhenStatusError: true,
  //   // validateStatus: (status) {
  //   //   return status! <= 500;
  //   // }
  // ));

  // final Dio dioAuthenticateNotification = Dio(BaseOptions(
  //   baseUrl: ApiUrlsConstant.baseUrlForNotificationAuth,
  //   receiveDataWhenStatusError: true,
  //   // validateStatus: (status) {
  //   //   return status! <= 500;
  //   // }
  // ));
  //
  // String getErrorFromException(DioException e) {
  //   if (e.type == DioExceptionType.receiveTimeout ||
  //       e.type == DioExceptionType.connectionTimeout ||
  //       e.type == DioExceptionType.sendTimeout) {
  //     return AppText.connectionTimeout;
  //   } else if (e.type == DioExceptionType.cancel) {
  //     return AppText.cancelRequest;
  //   } else if (e.type == DioExceptionType.badResponse) {
  //     int statusCode = (e).response?.statusCode ?? 0;
  //     if (statusCode == 400) {
  //       return AppText.badRequest;
  //     } else if (statusCode == 401) {
  //       return AppText.unauthorized;
  //     } else if (statusCode == 403) {
  //       return AppText.forbidden;
  //     } else if (statusCode == 404) {
  //       return AppText.notFound;
  //     } else if (statusCode == 500) {
  //       return AppText.internalServerError;
  //     } else if (statusCode == 502) {
  //       return AppText.badGateAway;
  //     } else if (statusCode == 429) {
  //       return AppText.soManyBadRequest;
  //     } else if (statusCode == 426) {
  //       return AppText.soManyBadRequest;
  //     } else if (statusCode == 503) {
  //       return AppText.soManyBadRequest;
  //     } else {
  //       return AppText.defaultErrorMessage;
  //     }
  //   } else if (e.type == DioExceptionType.unknown ||
  //       e.type == DioExceptionType.connectionError) {
  //     if (e.message?.contains("SocketException") ?? true) {
  //       return AppText.unexpectedErrorOccurred;
  //     } else {
  //       return AppText.noInternet;
  //     }
  //   } else {
  //     return AppText.defaultErrorMessage;
  //   }
  // }


}
