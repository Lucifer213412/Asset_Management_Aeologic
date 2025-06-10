import 'dart:io';

import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:shared_preferences/shared_preferences.dart';

Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  String accessToken = SharedPreference.accessToken();
  return accessToken;
}

class DioClient {
  final String baseUrl;

  late Dio _dio;

  final List<Interceptor>? interceptors;

  DioClient(
      this.baseUrl,
      Dio dio, {
        this.interceptors,
      }) {
    _dio = dio;

    // Set base options
    _dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(milliseconds: Duration.millisecondsPerMinute),
      receiveTimeout: const Duration(milliseconds: Duration.millisecondsPerMinute),
      headers: {
        'Content-Type': 'application/json',
      },
      receiveDataWhenStatusError: true, validateStatus: (status) => true,
    );

    // Add custom interceptors
    if (interceptors?.isNotEmpty ?? false) {
      _dio.interceptors.addAll(interceptors!);
    }

    // Add auth token interceptor conditionally
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final skipAuth = options.extra['skipAuth'] == true;

        if (!skipAuth) {
          final token = await getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }

        handler.next(options);
      },
    ));

    // Logging interceptor in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
      ));
    }
  }

  Future<Response> get(
      String uri, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onReceiveProgress,
        bool skipAuth = false,
      }) async {
    try {
      final response = await _dio.get(
        uri,
        queryParameters: queryParameters,
        options: _buildOptions(options, skipAuth),
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      _handleError(e);
      rethrow; // Make sure to rethrow to preserve stack
    }
  }

  Future<Response> post(
      String uri, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
        bool skipAuth = false,
      }) async {
    try {
      final response = await _dio.post(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: _buildOptions(options, skipAuth),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response; // ✅ Return full response
    }  on DioException catch  (e) {
      throw (getErrorFromException(e));
      /// Make sure to rethrow to preserve stack
    }
  }


  Future<dynamic> patch(
      String uri, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
        bool skipAuth = false,
      }) async {
    try {
      final response = await _dio.patch(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: _buildOptions(options, skipAuth),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } catch (e) {
      _handleError(e);
    }
  }

  Future<dynamic> delete(
      String uri, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        bool skipAuth = false,
      }) async {
    try {
      final response = await _dio.delete(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: _buildOptions(options, skipAuth),
        cancelToken: cancelToken,
      );
      return response.data;
    } catch (e) {
      _handleError(e);
    }
  }

  Future<dynamic> put(
      String uri, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        CancelToken? cancelToken,
        ProgressCallback? onSendProgress,
        ProgressCallback? onReceiveProgress,
        bool skipAuth = false,
      }) async {
    try {
      final response = await _dio.put(
        uri,
        data: data,
        queryParameters: queryParameters,
        options: _buildOptions(options, skipAuth),
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } catch (e) {
      _handleError(e);
    }
  }

  // Attach skipAuth to options.extra
  Options _buildOptions(Options? options, bool skipAuth) {
    options ??= Options();
    options.extra ??= {};
    options.extra!['skipAuth'] = skipAuth;
    return options;
  }
  String getErrorFromException(DioException e) {
    if (e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return AppString.connectionTimeout;
    } else if (e.type == DioExceptionType.cancel) {
      return AppString.cancelRequest;
    } else if (e.type == DioExceptionType.badResponse) {
      int statusCode = (e).response?.statusCode ?? 0;
      if (statusCode == 400) {
        return AppString.badRequest;
      } else if (statusCode == 401) {
        return AppString.unauthorized;
      } else if (statusCode == 403) {
        return AppString.forbidden;
      } else if (statusCode == 404) {
        return AppString.notFound;
      } else if (statusCode == 500) {
        return AppString.internalServerError;
      } else if (statusCode == 502) {
        return AppString.badGateAway;
      } else if (statusCode == 429) {
        return AppString.soManyBadRequest;
      } else if (statusCode == 426) {
        return AppString.soManyBadRequest;
      } else if (statusCode == 503) {
        return AppString.soManyBadRequest;
      } else {
        return AppString.defaultErrorMessage;
      }
    } else if (e.type == DioExceptionType.unknown ||
        e.type == DioExceptionType.connectionError) {
      if (e.message?.contains("SocketException") ?? true) {
        return AppString.unexpectedErrorOccurred;
      } else {
        return AppString.noInternet;
      }
    } else {
      return AppString.defaultErrorMessage;
    }
  }


  // Error handling helper
  void _handleError(dynamic e) {
    if (e is SocketException) {
      throw const SocketException("No Internet connection.");
    } else if (e is FormatException) {
      throw const FormatException("Unable to process the data.");
    } else if (e is DioError) {
      throw e.response?.data ?? e.message;
    } else {
      throw e; // <-- Replace rethrow with throw e
    }
  }
}
