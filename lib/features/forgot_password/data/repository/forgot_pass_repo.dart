import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../../core/global/app_global.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/app_exception.dart';
import '../model/request/forgot_pass_request.dart';
import '../model/request/update_password_request.dart';
import '../model/request/verify_otp_request.dart';

class ForgotPassRepo {

  Future<ApiResponse> sendOtp(ForgotPassRequest request) async {
    return _post(ApiEndpoints.forgotPassword, request.toJson());
  }

  Future<ApiResponse> verifyOtp(VerifyOtpRequest request) async {
    return _post(ApiEndpoints.forgotPasswordVerifyOtp, request.toJson());
  }

  Future<ApiResponse> updatePassword(UpdatePasswordRequest request) async {
    return _post(ApiEndpoints.updatePassword, request.toJson());
  }

  Future<ApiResponse> resendOtp(ForgotPassRequest request) async {
    return _post(ApiEndpoints.forgotPasswordResendOtp, request.toJson());
  }

  Future<ApiResponse> _post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      final url = Uri.parse('${AppGlobal.baseUrl}$endpoint');
      final response = await http.post(
        url,
        headers: AppGlobal.headers,
        body: jsonEncode(body),
      );

      late final Map<String, dynamic> json;
      try {
        json = jsonDecode(response.body) as Map<String, dynamic>;
      } on FormatException {
        throw AppException(
          'Unexpected server response (${response.statusCode})',
          statusCode: response.statusCode,
        );
      }

      final apiResponse = ApiResponse.fromJson(json, null);

      if (apiResponse.success) {
        return apiResponse;
      } else {
        throw AppException(
          apiResponse.error ?? apiResponse.message ?? 'Something went wrong, please try again.',
          statusCode: response.statusCode,
        );
      }
    } on AppException {
      rethrow;
    } catch (e) {
      log('ForgotPass Repo Error: $e');
      throw AppException(
        'Failed to connect to the server. Please try again later.',
        statusCode: 500,
      );
    }
  }
}
