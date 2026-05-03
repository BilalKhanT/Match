import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/network/error_mapper.dart';
import '../data/model/request/forgot_pass_request.dart';
import '../data/model/request/update_password_request.dart';
import '../data/model/request/verify_otp_request.dart';
import '../data/repository/forgot_pass_repo.dart';
import 'forgot_pass_state.dart';

class ForgotPassCubit extends Cubit<ForgotPassState> {
  ForgotPassCubit() : super(ForgotPassInitial());

  final ForgotPassRepo _forgotPassRepo = ForgotPassRepo();

  final passController = TextEditingController();
  final confirmPassController = TextEditingController();

  final passFocusNode = FocusNode();
  final confirmPassFocusNode = FocusNode();

  bool _buttonDisabled = true;
  bool get buttonDisabled => _buttonDisabled;

  Future<void> resendOtp(String email) async {
    emit(ForgotPassLoading(false));
    try {
      final request = ForgotPassRequest(email: email);
      final response = await _forgotPassRepo.resendOtp(request);
      emit(
        ForgotPassOtpResent(
          'Password Reset OTP',
          response.message ?? 'OTP has been resent to your email',
        ),
      );
    } on AppException catch (e) {
      emit(ForgotPassError('Failed to resend OTP', e.message));
    } catch (e) {
      emit(
        ForgotPassError('Failed to resend OTP', ErrorMapper.toUserMessage(e)),
      );
    }
  }

  Future<void> verifyOtp(String email, String otp) async {
    if (buttonDisabled) {
      emit(ForgotPassLoading(false));
      try {
        final request = VerifyOtpRequest(
          email: email,
          otp: otp,
        );
        final response = await _forgotPassRepo.verifyOtp(request);
        if (response.success) {
          _buttonDisabled = false;
          emit(ForgotPassOtpVerified());
        } else {
          emit(
            ForgotPassError(
              'Verification failed',
              response.message ?? 'OTP verification failed, please try again.',
            ),
          );
        }
      } on AppException catch (e) {
        emit(ForgotPassError('Verification failed', e.message));
      } catch (e) {
        emit(
          ForgotPassError('Verification failed', ErrorMapper.toUserMessage(e)),
        );
      }
    }
  }

  Future<void> updatePassword(String email) async {
    emit(ForgotPassLoading(true));
    try {
      final request = UpdatePasswordRequest(
        email: email,
        newPassword: passController.text.trim(),
      );
      final response = await _forgotPassRepo.updatePassword(request);
      emit(
        ForgotPassSuccess(
          'Password updated successfully',
          response.message ??
              'Your password has been updated, please login using new password',
        ),
      );
    } on AppException catch (e) {
      emit(ForgotPassError('Password reset failed', e.message));
    } catch (e) {
      emit(
        ForgotPassError('Password reset failed', ErrorMapper.toUserMessage(e)),
      );
    }
  }

  @override
  Future<void> close() {
    passController.dispose();
    confirmPassController.dispose();
    passFocusNode.dispose();
    confirmPassFocusNode.dispose();
    return super.close();
  }
}
