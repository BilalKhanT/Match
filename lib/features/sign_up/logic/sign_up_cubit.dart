import 'package:Match/core/local/preferences/secure_prefs.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/network/error_mapper.dart';
import '../data/model/request/sign_up_complete_request.dart';
import '../data/model/request/sign_up_initiate_request.dart';
import '../data/model/request/sign_up_resend_otp_request.dart';
import '../data/repository/sign_up_repo.dart';
import 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpInitial());

  final SignUpRepo _signUpRepo = SignUpRepo();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final passFocusNode = FocusNode();
  final confirmPassFocusNode = FocusNode();

  Future<void> initiateSignUp() async {
    emit(SignUpLoading());
    try {
      final request = SignUpInitiateRequest(
        email: emailController.text.trim(),
        name: nameController.text.trim(),
        password: passController.text.trim(),
      );
      final response = await _signUpRepo.initiateSignUp(request);
      emit(
        SignUpOtpSent(
          'OTP Sent',
          response.message ?? 'OTP sent to your email',
          emailController.text.trim(),
        ),
      );
    } on AppException catch (e) {
      emit(SignUpError('Sign up failed', e.message));
    } catch (e) {
      emit(SignUpError('Sign up failed', ErrorMapper.toUserMessage(e)));
    }
  }

  Future<void> completeSignUp(String otp) async {
    emit(SignUpLoading());
    try {
      final request = SignUpCompleteRequest(
        email: emailController.text.trim(),
        otp: otp,
      );
      final response = await _signUpRepo.completeSignUp(request);
      if (response.success && response.data != null) {
        SecurePreferences.instance.setIsLoggedIn(true);
        SecurePreferences.instance.setUserName(response.data!.name);
        SecurePreferences.instance.setUserId(response.data!.id);
        emit(
          SignUpSuccess(
            'Account Created',
            response.message ?? 'Your account has been created successfully',
          ),
        );
      }
    } on AppException catch (e) {
      emit(SignUpError('Verification failed', e.message));
    } catch (e) {
      emit(SignUpError('Verification failed', ErrorMapper.toUserMessage(e)));
    }
  }

  Future<void> resendOtp() async {
    try {
      final request = SignUpResendOtpRequest(
        email: emailController.text.trim(),
      );
      final response = await _signUpRepo.resendOtp(request);
      emit(
        SignUpOtpResent(
          'OTP Resent',
          response.message ?? 'OTP has been resent to your email',
        ),
      );
    } on AppException catch (e) {
      emit(SignUpError('Resend failed', e.message));
    } catch (e) {
      emit(SignUpError('Resend failed', ErrorMapper.toUserMessage(e)));
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passController.dispose();
    confirmPassController.dispose();
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    passFocusNode.dispose();
    confirmPassFocusNode.dispose();
    return super.close();
  }
}
