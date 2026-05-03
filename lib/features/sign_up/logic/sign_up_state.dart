import 'package:equatable/equatable.dart';

sealed class SignUpState extends Equatable {
  const SignUpState();

  @override
  List<Object?> get props => [];
}

class SignUpInitial extends SignUpState {}

class SignUpLoading extends SignUpState {}

class SignUpOtpSent extends SignUpState {
  final String title;
  final String msg;
  final String email;

  const SignUpOtpSent(this.title, this.msg, this.email);

  @override
  List<Object?> get props => [title, msg, email];
}

class SignUpOtpResent extends SignUpState {
  final String title;
  final String msg;

  const SignUpOtpResent(this.title, this.msg);

  @override
  List<Object?> get props => [title, msg];
}

class SignUpSuccess extends SignUpState {
  final String title;
  final String msg;

  const SignUpSuccess(this.title, this.msg);

  @override
  List<Object?> get props => [title, msg];
}

class SignUpError extends SignUpState {
  final String errorTitle;
  final String errorMsg;

  const SignUpError(this.errorTitle, this.errorMsg);

  @override
  List<Object?> get props => [errorTitle, errorMsg];
}
