import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../../core/global/app_global.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/app_exception.dart';
import '../../../login/data/model/response/user_model.dart';
import '../model/request/sign_up_complete_request.dart';
import '../model/request/sign_up_initiate_request.dart';
import '../model/request/sign_up_resend_otp_request.dart';

class SignUpRepo {
  Future<ApiResponse> initiateSignUp(SignUpInitiateRequest request) async {
    return _post(ApiEndpoints.signUpInitiate, request.toJson());
  }

  Future<ApiResponse<UserModel>> completeSignUp(
    SignUpCompleteRequest request,
  ) async {
    try {
      final url = Uri.parse(
        '${AppGlobal.baseUrl}${ApiEndpoints.signUpComplete}',
      );
      final response = await http.post(
        url,
        headers: AppGlobal.headers,
        body: jsonEncode(request.toJson()),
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

      final apiResponse = ApiResponse.fromJson(json, UserModel.fromJson);

      if (apiResponse.success) {
        return apiResponse;
      } else {
        throw AppException(
          apiResponse.error ??
              apiResponse.message ??
              'Signup failed, please try again.',
          statusCode: response.statusCode,
        );
      }
    } on AppException {
      rethrow;
    } catch (e) {
      log('SignUp Complete Error: $e');
      throw AppException(
        'Failed to connect to the server. Please try again later.',
        statusCode: 500,
      );
    }
  }

  Future<ApiResponse> resendOtp(SignUpResendOtpRequest request) async {
    return _post(ApiEndpoints.signUpResendOtp, request.toJson());
  }

  Future<ApiResponse> _post(String endpoint, Map<String, dynamic> body) async {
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
          apiResponse.error ??
              apiResponse.message ??
              'Something went wrong, please try again.',
          statusCode: response.statusCode,
        );
      }
    } on AppException {
      rethrow;
    } catch (e) {
      log('SignUp Repo Error: $e');
      throw AppException(
        'Failed to connect to the server. Please try again later.',
        statusCode: 500,
      );
    }
  }
}
