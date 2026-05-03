class SignUpResendOtpRequest {
  final String email;

  SignUpResendOtpRequest({required this.email});

  Map<String, dynamic> toJson() {
    return {'email': email};
  }
}
