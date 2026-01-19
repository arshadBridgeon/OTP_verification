import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://api.vakar.in",
      headers: {"Content-Type": "application/json"},
    ),
  );

  Future<Response> loginWithOtp({
    required String mobile,
    required String fcmToken,
    String? otp,
  }) async {
    final data = {
      "mobile": mobile,
      "fcmToken": fcmToken,
    };

    if (otp != null) {
      data["otp"] = otp;
    }

    final response =
        await _dio.post("/auth/loginWithOtp", data: data);

    debugPrint("api working response : ${response.data}");
    return response;
  }
}