import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:task_codeedex/features/login/service/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String errorMessage = '';

  Future<bool> sendOtp(String mobile, String fcmToken) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _authService.loginWithOtp(
        mobile: mobile,
        fcmToken: fcmToken,
        
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      errorMessage = e.response?.data['message'] ?? 'OTP send failed';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> verifyOtp(String mobile, String otp) async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await _authService.loginWithOtp(
        mobile: mobile,
        fcmToken: "dfdsfdsfsdfdffd",
        otp: otp,
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      errorMessage = e.response?.data['message'] ?? 'Invalid OTP';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}