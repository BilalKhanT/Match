import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../../core/global/app_global.dart';
import '../../../../core/network/api_response.dart';
import '../model/response/user_model.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/app_exception.dart';
import '../model/request/login_request.dart';

class LoginRepo {
  Future<ApiResponse<UserModel>> emailLogin(LoginRequest request) async {
    try {
      final url = Uri.parse('${AppGlobal.baseUrl}${ApiEndpoints.login}');
      final response = await http.post(
        url,
        headers: AppGlobal.headers,
        body: jsonEncode(request.toJson()),
      );

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final apiResponse = ApiResponse.fromJson(json, UserModel.fromJson);

      if (response.statusCode == 200 && apiResponse.success) {
        return apiResponse;
      } else {
        throw AppException(
          apiResponse.error ?? apiResponse.message ?? 'Login failed',
          statusCode: response.statusCode,
        );
      }
    } on AppException {
      rethrow;
    } catch (e) {
      log('Login Repo Error: $e');
      throw AppException(
        'Failed to connect to the server. Please try again later.',
        statusCode: 500,
      );
    }
  }
}
