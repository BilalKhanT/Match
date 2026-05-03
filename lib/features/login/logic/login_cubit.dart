import 'package:Match/features/forgot_password/data/repository/forgot_pass_repo.dart';
import 'package:Match/features/login/data/model/request/login_request.dart';
import 'package:Match/features/login/data/repository/login_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../core/local/preferences/secure_prefs.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/network/error_mapper.dart';
import '../../forgot_password/data/model/request/forgot_pass_request.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  final LoginRepo _loginRepo = LoginRepo();
  final ForgotPassRepo _forgotPassRepo = ForgotPassRepo();

  final emailController = TextEditingController();
  final passController = TextEditingController();

  final emailFocusNode = FocusNode();
  final passFocusNode = FocusNode();

  Future<void> loginUser() async {
    emit(LoginLoading());
    try {
      final request = LoginRequest(
        email: emailController.text.trim(),
        password: passController.text.trim(),
      );
      final response = await _loginRepo.emailLogin(request);
      if (response.success && response.data != null) {
        SecurePreferences.instance.setIsLoggedIn(true);
        SecurePreferences.instance.setUserName(response.data!.name);
        SecurePreferences.instance.setUserId(response.data!.id);
        emit(
          LoginSuccess(
            'Login Successful',
            response.message ?? 'You have been successfully logged in.',
          ),
        );
      }
    } on AppException catch (e) {
      _clearControllers();
      emit(LoginError('Failed to login', e.message));
    } catch (e) {
      _clearControllers();
      emit(
        LoginError(
          'Failed to login',
          'Something went wrong, please try again.',
        ),
      );
    }
  }

  Future<void> sendOtp() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      emit(LoginInitial());
      emit(
        const LoginError(
          'Email required',
          'Please enter your email address to reset your password.',
        ),
      );
      return;
    }
    final emailRegex = RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$');
    if (!emailRegex.hasMatch(email)) {
      emit(LoginInitial());
      emit(
        const LoginError(
          'Invalid email',
          'Please enter a valid email address.',
        ),
      );
      return;
    }
    try {
      final request = ForgotPassRequest(email: email);
      final response = await _forgotPassRepo.sendOtp(request);
      if (response.success) {
        emit(
          NavigateToForgotPass(
            'Reset Otp Sent',
            response.message ??
                'Password reset OTP has been sent to your email',
            email,
          ),
        );
      }
    } on AppException catch (e) {
      emit(LoginError('Failed to send OTP', e.message));
    } catch (e) {
      emit(LoginError('Failed to send OTP', ErrorMapper.toUserMessage(e)));
    }
  }

  void _clearControllers() {
    passController.clear();
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passController.dispose();
    emailFocusNode.dispose();
    passFocusNode.dispose();
    return super.close();
  }
}
