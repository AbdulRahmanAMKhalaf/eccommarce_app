import 'dart:developer';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:quickmind_app/core/network/api_const.dart';
import 'package:quickmind_app/core/network/interceptors.dart';
import 'package:quickmind_app/core/storage/secure_storage.dart';

class CustomDio {
  final SecureStorage customSecureStorage;
  final String baseUrl;
  final Connectivity? connectivity; // Optional: for offline handling

  CustomDio({
    required this.customSecureStorage,
    this.connectivity,
    String? baseUrl,
  }) : baseUrl = baseUrl ?? ApiConst.baseUrl;
  Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      if (connectivity != null)
        buildConnectivityInterceptor(connectivity: connectivity),
      buildAuthInterceptor(),
      if (kDebugMode) buildLoggingInterceptor(),
      buildErrorInterceptor(),
    ]);

    log('✅ Dio initialized successfully with base URL: $baseUrl');
    return dio;
  }
}
