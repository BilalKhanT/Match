import 'package:equatable/equatable.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String successTitle;
  final String successMessage;

  const LoginSuccess(this.successTitle, this.successMessage);

  @override
  List<Object?> get props => [successTitle, successMessage];
}

class LoginError extends LoginState {
  final String errorTitle;
  final String errorMsg;

  const LoginError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}

class NavigateToForgotPass extends LoginState {
  final String successTitle;
  final String successMessage;
  final String email;

  const NavigateToForgotPass(
    this.successTitle,
    this.successMessage,
    this.email,
  );

  @override
  List<Object?> get props => [successTitle, successMessage, email];
}
