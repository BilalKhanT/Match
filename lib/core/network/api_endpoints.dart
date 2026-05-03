class ApiEndpoints {
  // Auth endpoints
  static const String login = '/api/v1/auth/login';
  static const String signUpGoogle = '/api/v1/auth/signup/google';
  static const String signUpInitiate = '/api/v1/auth/signup/initiate';
  static const String signUpComplete = '/api/v1/auth/signup/complete';
  static const String signUpResendOtp = '/api/v1/auth/signup/resend-otp';
  static const String forgotPassword = '/api/v1/auth/forgot-password';
  static const String forgotPasswordVerifyOtp =
      '/api/v1/auth/verify-forgot-password-otp';
  static const String forgotPasswordResendOtp =
      '/api/v1/auth/forgot-password/resend-otp';
  static const String updatePassword = '/api/v1/auth/update-password';
}
