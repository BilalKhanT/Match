class SignUpCompleteRequest {
  final String email;
  final String otp;

  SignUpCompleteRequest({required this.email, required this.otp});

  Map<String, dynamic> toJson() {
    return {'email': email, 'otp': otp};
  }
}
