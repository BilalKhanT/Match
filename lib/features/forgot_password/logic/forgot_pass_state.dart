import 'package:equatable/equatable.dart';

sealed class ForgotPassState extends Equatable {
  const ForgotPassState();

  @override
  List<Object?> get props => [];
}

class ForgotPassInitial extends ForgotPassState {}

class ForgotPassOtpResent extends ForgotPassState {
  final String successTitle;
  final String successMessage;

  const ForgotPassOtpResent(this.successTitle, this.successMessage);

  @override
  List<Object?> get props => [successTitle, successMessage];
}

class ForgotPassOtpVerified extends ForgotPassState {}

class ForgotPassLoading extends ForgotPassState {
  final bool showLoader;

  const ForgotPassLoading(this.showLoader);

  @override
  List<Object?> get props => [showLoader];
}

class ForgotPassEnable extends ForgotPassState {}

class ForgotPassSuccess extends ForgotPassState {
  final String successTitle;
  final String successMessage;

  const ForgotPassSuccess(this.successTitle, this.successMessage);

  @override
  List<Object?> get props => [successTitle, successMessage];
}

class ForgotPassError extends ForgotPassState {
  final String errorTitle;
  final String errorMsg;

  const ForgotPassError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
